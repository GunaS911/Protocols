`timescale 1ns/1ps
module uart_tb;
reg clk,rst,tx_start;
reg [7:0] tx_data;
wire tx_busy, rx_done;
wire [7:0] rx_data;
uart_top uart_top_tb ( .clk(clk),.rst(rst),.tx_start(tx_start),.tx_data(tx_data),.tx_busy(tx_busy),.rx_done(rx_done),.rx_data(rx_data));
always #10 clk = ~clk;
task data;
	input [7:0]char;
	begin
	wait(tx_busy ==0 );
	@(negedge clk) 
	tx_data = char;
	tx_start = 1;
	@(negedge clk)
	tx_start = 0;
	wait(tx_busy == 0);
end
endtask
initial begin
	clk = 0;
	rst = 0;
	tx_start = 0;
	tx_data = 8'h00;
	#40
	rst = 1;
	data("S");
	data("U");
	data("C");
	data("C");
	data("E");
	data("S");
	data("S");
	data("F");
	data("U");
	data("L");
	wait(tx_busy == 0);
	wait(rx_done == 1);
	#1500;
	$finish;
end
always @(posedge clk)begin
	if(rx_done) begin
		$display("%c",rx_data);
	end
end
initial begin
	$dumpfile("uart.vcd");
	$dumpvars(0,uart_tb);

end
endmodule
