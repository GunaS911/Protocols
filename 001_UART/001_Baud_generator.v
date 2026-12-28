module baud(
input clk,
input rst,
output reg baud_tick
);
parameter baud = 9600 , sys_clk = 50000000;
localparam clk_div = sys_clk / baud;
reg [$clog2(clk_div)-1: 0]count;
always @(posedge clk or negedge rst)begin
	if(!rst)begin
		baud_tick <= 0;
		count <= 0;
	end
	else if(count == clk_div -1)begin
		baud_tick <= 1;
		count <= 0;
	end
	else begin
		baud_tick <= 0;
		count <= count+1;
	end
end
endmodule
