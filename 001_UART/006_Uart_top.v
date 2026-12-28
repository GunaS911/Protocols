module uart_top(
input clk,rst,tx_start,
input [7:0] tx_data,
output tx_busy , rx_done,
output [7:0]rx_data);
wire baud_tick;
wire tx_rx_data;
baud #(.sys_clk(50000000) , .baud(9600)) baud_top(.clk(clk),.rst(rst),.baud_tick(baud_tick));
uart_tx uart_tx_top(.clk(clk),.rst(rst),.tx_start(tx_start),.baud_tick(baud_tick),.tx_data(tx_data),.tx_busy(tx_busy),.tx_data_out(tx_rx_data));
uart_rx uart_rx_top(.clk(clk),.rst(rst),.rx_done(rx_done),.baud_tick(baud_tick),.rx_data(rx_data),.rx_data_in(tx_rx_data));
endmodule
