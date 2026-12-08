module pc_unit ( input clk, input reset, input en, input jump, input [3:0] jump_addr, output reg [3:0] pc_out );
always @ (posedge clk) begin
if (reset)
pc_out<=0;
else begin
if (en) begin
if (jump==1)
pc_out<=jump_addr;
else
pc_out<=pc_out + 1;
end
else
pc_out<=pc_out;
end
end
endmodule
