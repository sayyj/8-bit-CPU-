module mem_unit ( input clk, input reset, input [3:0] addr, input ena, input [7:0] data_in, output [7:0] data_out );
reg [7:0] mem [0:15];
assign data_out = mem[addr];
always @ (posedge clk) begin
if (ena)
mem[addr] <= data_in;
end
endmodule
