module tb;
reg clk, reset, load;
reg [7:0] new_inst;
wire [7:0] hold;

ir_unit uut ( .clk(clk), .reset(reset), .load(load), .new_inst(new_inst), .hold(hold));

always #5 clk= ~clk;

initial begin 
$dumpfile("dump.vcd");
$dumpvars;

clk=0;
reset=1;
load=0;
new_inst=0;

#10 reset=0;

#50 load=1;
new_inst=8'b10101001 ;

#10 load=0;

#50 $finish;

end
endmodule
