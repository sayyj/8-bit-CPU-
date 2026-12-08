module accu_unit ( input clk, input reset, input [1:0] alu_op, input [7:0] data_in, output reg [7:0] data_out );
localparam LOAD= 2'b00;
localparam ADD= 2'b01;
localparam SUB= 2'b10;
localparam HOLD=2'b11;
always @ (posedge clk) begin
if (reset)
data_out<=0;
else
case (alu_op)
LOAD: data_out<=data_in;
ADD: data_out<=data_out + data_in;
SUB: data_out<= data_out - data_in;
HOLD: data_out<= data_out;
endcase
end 
endmodule
