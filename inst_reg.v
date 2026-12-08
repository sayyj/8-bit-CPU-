module ir_unit ( input clk, input reset, input load, input [7:0] new_inst, output reg [7:0] hold);
always @ (posedge clk) begin
if (reset)
hold<=0;
else begin
if (load==1)
hold<=new_inst;
else
hold <=hold;
end 
end
endmodule
