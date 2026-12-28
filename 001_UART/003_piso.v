module piso(
input clk,
input rst,
input load,
input shift_ena,
input [9:0]parallel_in,
output reg serial_out
);
reg [9:0]shift_reg;
always@(posedge clk or negedge rst)begin
	if(!rst)begin
		shift_reg <= 10'b1;
		serial_out <= 1'b1;
	end
	else if(load)
		shift_reg <= parallel_in;
	else if(shift_ena) begin
		serial_out <= shift_reg[0];
		shift_reg <= shift_reg >> 1;
	end
end
endmodule

