module tb;
reg clk, reset;
wire [7:0] out_val;

cpu DUT (.clk(clk), .reset(reset), .out_val(out_val));

always #5 clk = ~clk;

always @(posedge clk) begin
    #1;
    $display("time=%0d state=%b pc=%h ir=%h mem_addr=%h mem_out=%h acc=%h",
              $time, DUT.state, DUT.pc_out, DUT.ir_out, DUT.mem_addr, DUT.mem_out, DUT.acc_out);
end

initial begin
    $dumpfile("dump.vcd");
    $dumpvars;

    clk = 0;
    reset = 1;
    #10;

    DUT.MEM.mem[0]  = 8'h1E;
    DUT.MEM.mem[1]  = 8'h2F;
    DUT.MEM.mem[2]  = 8'h60;
    DUT.MEM.mem[3]  = 8'h70;
    DUT.MEM.mem[14] = 8'd3;
    DUT.MEM.mem[15] = 8'd5;

    reset = 0;

    #200 $finish;
end
endmodule
