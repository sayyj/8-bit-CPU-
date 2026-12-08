module tb;
reg clk, reset, ena;
reg [3:0] addr;
reg [7:0] data_in;
wire [7:0] data_out;

mem_unit uut ( .clk(clk), .reset(reset), .addr(addr), .ena(ena), .data_in(data_in), .data_out(data_out));

always #5 clk = ~clk;

initial begin
    $dumpfile("dump.vcd");
    $dumpvars;

    clk = 0;
    reset = 1;
    ena = 0;
    addr = 0;
    data_in = 0;

    #10 reset = 0;

    // WRITE: store value 8'hAA at address 5
    #10 addr = 4'd5;
        data_in = 8'hAA;
        ena = 1;

    // Move to a different address, still writing, to prove data isn't overwriting wrong slots
    #10 addr = 4'd7;
        data_in = 8'h55;

    // READ back: switch to read mode, go back to address 5
    #10 ena = 0;
        addr = 4'd5;

    // data_out should now show AA (proving address 5 correctly stored what we wrote)

    #10 addr = 4'd7;

    // data_out should now show 55 (proving address 7 stored a DIFFERENT value correctly)

    #20 $finish;
end
endmodule
