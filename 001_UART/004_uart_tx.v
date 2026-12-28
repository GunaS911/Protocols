module uart_tx( 
input clk , rst, tx_start,baud_tick,
input [7:0] tx_data,
output reg tx_busy,
output tx_data_out
);
reg load_piso , shift_piso;
wire [9:0]uart_frame;
reg [4:0]bit_count;
frame_gen fg_tx(.data_in(tx_data),
	.frame(uart_frame));
piso piso_tx(.clk(clk), 
	.rst(rst), 
	.load(load_piso),
	.shift_ena(shift_piso),
	.parallel_in(uart_frame),
	.serial_out(tx_data_out));
always @(posedge clk or negedge rst)begin
	if(!rst) begin
		load_piso <= 0;
		shift_piso <= 0;
		tx_busy <= 0;
		bit_count <= 0;
	end
	else begin
		load_piso <= 0;
		shift_piso <= 0;
		if(tx_start && ~tx_busy)begin
			tx_busy <= 1;
			bit_count <= 0;
			load_piso <= 1;
		end
		else if(tx_start && baud_tick) begin
			shift_piso <= 1;
			bit_count <= bit_count + 1;
			if (bit_count == 9)begin
				tx_busy = 0;
			end
		end
	end
end
endmodule
