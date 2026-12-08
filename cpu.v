module cpu (
    input clk,
    input reset,
    output [7:0] out_val
);

    localparam FETCH1   = 3'b000;
    localparam FETCH2   = 3'b001;
    localparam DECODE   = 3'b010;
    localparam EXECUTE  = 3'b011;
    localparam MEM_WAIT = 3'b100;
    localparam HALT     = 3'b101;
    reg [2:0] state;

    localparam NOP = 4'b0000;
    localparam LDA = 4'b0001;
    localparam ADD = 4'b0010;
    localparam SUB = 4'b0011;
    localparam STA = 4'b0100;
    localparam JMP = 4'b0101;
    localparam OUT = 4'b0110;
    localparam HLT = 4'b0111;

    localparam ALU_LOAD = 2'b00;
    localparam ALU_ADD  = 2'b01;
    localparam ALU_SUB  = 2'b10;
    localparam ALU_HOLD = 2'b11;

    wire [3:0] pc_out;
    reg        pc_en;
    reg        pc_jump;
    reg  [3:0] pc_jump_addr;

    wire [7:0] ir_out;
    reg        ir_load;
    reg  [7:0] ir_new_inst;

    wire [7:0] acc_out;
    reg  [1:0] alu_op;
    reg  [7:0] acc_data_in;

    wire [7:0] mem_out;
    reg        mem_ena;
    reg  [3:0] mem_addr;
    reg  [7:0] mem_data_in;

    pc_unit PC (
        .clk(clk), .reset(reset),
        .en(pc_en), .jump(pc_jump), .jump_addr(pc_jump_addr),
        .pc_out(pc_out)
    );

    ir_unit IR (
        .clk(clk), .reset(reset),
        .load(ir_load), .new_inst(ir_new_inst),
        .hold(ir_out)
    );

    accu_unit ACC (
        .clk(clk), .reset(reset),
        .alu_op(alu_op), .data_in(acc_data_in),
        .data_out(acc_out)
    );

    mem_unit MEM (
        .clk(clk), .reset(reset),
        .addr(mem_addr), .ena(mem_ena), .data_in(mem_data_in),
        .data_out(mem_out)
    );

    assign out_val = acc_out;

    always @(posedge clk) begin
        if (reset) begin
            state <= FETCH1;
            pc_en <= 0;
        end else begin
            pc_en  <= 0;
            alu_op <= ALU_HOLD;

            case (state)

                FETCH1: begin
                    mem_ena  <= 0;
                    mem_addr <= pc_out;
                    pc_jump  <= 0;
                    pc_en    <= 1;
                    state    <= FETCH2;
                end

                FETCH2: begin
                    ir_load     <= 1;
                    ir_new_inst <= mem_out;
                    state       <= DECODE;
                end

                DECODE: begin
                    ir_load <= 0;
                    state   <= EXECUTE;
                end

                EXECUTE: begin
                    case (ir_out[7:4])

                        LDA, ADD, SUB: begin
                            mem_ena  <= 0;
                            mem_addr <= ir_out[3:0];
                            state    <= MEM_WAIT;
                        end

                        STA: begin
                            mem_ena     <= 1;
                            mem_addr    <= ir_out[3:0];
                            mem_data_in <= acc_out;
                            state       <= FETCH1;
                        end

                        JMP: begin
                            pc_jump      <= 1;
                            pc_jump_addr <= ir_out[3:0];
                            pc_en        <= 1;
                            state        <= FETCH1;
                        end

                        OUT: begin
                            state <= FETCH1;
                        end

                        HLT: begin
                            state <= HALT;
                        end

                        default: begin
                            state <= FETCH1;
                        end

                    endcase
                end

                MEM_WAIT: begin
                    case (ir_out[7:4])
                        LDA: alu_op <= ALU_LOAD;
                        ADD: alu_op <= ALU_ADD;
                        SUB: alu_op <= ALU_SUB;
                        default: alu_op <= ALU_HOLD;
                    endcase
                    acc_data_in <= mem_out;
                    state       <= FETCH1;
                end

                HALT: begin
                    state <= HALT;
                end

            endcase
        end
    end

endmodule
