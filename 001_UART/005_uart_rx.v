module uart_rx(
input clk, rst,rx_data_in,
output reg [7:0] rx_data,
output reg rx_done);
reg[7:0] data_reg;
reg[3:0] bit_count;
reg[12:0]sample;
parameter IDLE = 3'd0,
	START = 3'd1,
	DATA = 3'd2,
	STOP = 3'd3;
reg [1:0]state;
parameter clkf = 50000000;
parameter baud = 9600;
localparam bit_period = clkf / baud;
localparam half_period = bit_period / 2;
always @(posedge clk or negedge rst)begin
	if(!rst)begin
		sample <= 0;
		bit_count<=0;
		rx_data <= 0;
		rx_done <= 0;
		state <= IDLE;
		data_reg <= 0;
	end
	else begin
		rx_done <= 0;
		case(state)
			IDLE : begin
				sample <= 0;
				bit_count <= 0;
				if(!rx_data_in)
					state <= START;
			end
			START : begin
				if(sample == half_period - 1)begin
					sample <= 0;
					if(!rx_data_in)
						state <= DATA;
					else
						state <= IDLE;
				end
				else
					sample <= sample + 1;
			end
			DATA : begin
				if (sample == bit_period -1)begin
					sample <= 0;
					data_reg <= {rx_data_in , data_reg[7:1]};
					rx_data <= data_reg;
					if(bit_count == 7)begin
						bit_count <= 0;
						state <= STOP;
					end
					else begin
						bit_count <= bit_count +1;
					end
				end
				else begin
					sample <= sample + 1;
				end
			end
			STOP :begin
				if(sample == bit_period - 1)begin
					sample <=0;
					if(rx_data_in) begin
						rx_data <= data_reg;
						rx_done <= 1;
						state <= IDLE;
					end
					else
						state <= IDLE;
				end
				else
					sample <= sample + 1;
			end
			default :  begin
				state <= IDLE;
			       sample <= 0;
		       end
	       endcase
       end	       

end 
endmodule
