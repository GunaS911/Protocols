module frame_gen(input [7:0]data_in, output [9:0]frame);
assign frame = {1,data_in,0};
endmodule
