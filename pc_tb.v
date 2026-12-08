module tb;
    reg clk, reset, jump;
    reg [3:0] jump_addr;
    wire [3:0] pc_out;

    pc_unit uut (.clk(clk), .reset(reset), .jump(jump), .jump_addr(jump_addr), .pc_out(pc_out));

    always #5 clk = ~clk;

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars;

        clk = 0;
        reset = 1;
        jump = 0;
        jump_addr = 0;

        #10 reset = 0;

        #50 jump = 1;
        jump_addr = 4'b1010;

        #10 jump = 0;

        #50 $finish;
    end
endmodule
