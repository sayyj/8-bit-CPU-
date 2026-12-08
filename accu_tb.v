module tb;
reg clk, reset;
reg [1:0] alu_op;
reg [7:0] data_in;
wire [7:0] data_out;

acc_unit uut ( .clk(clk), .reset(reset), .alu_op(alu_op), .data_in(data_in), .data_out(data_out));

localparam LOAD = 2'b00;
localparam ADD  = 2'b01;
localparam SUB  = 2'b10;
localparam HOLD = 2'b11;

always #5 clk = ~clk;

initial begin
    $dumpfile("dump.vcd");
    $dumpvars;

    clk = 0;
    reset = 1;
    alu_op = 0;
    data_in = 0;

    #10 reset = 0;

    #10 alu_op = LOAD;
        data_in = 8'd10;      // data_out should become 10

    #10 alu_op = ADD;
        data_in = 8'd5;       // data_out should become 10+5 = 15

    #10 alu_op = SUB;
        data_in = 8'd3;       // data_out should become 15-3 = 12

    #10 alu_op = HOLD;
        data_in = 8'd99;      // data_out should stay at 12, ignoring this value

    #20 $finish;
end
endmodule
