// top-level design for sequence 101

module top_seq_timer(hex_1s,out,clk_led,in,clk_in,rst_n);
	// ports
	input  	 	 in;
	input 		 clk_in;
	input  		 rst_n;
	output 		 out;
	output 		 clk_led;
	output [0:6] hex_1s;
	
	//nets
	wire clk_w;
	wire [2:0] state_w;
	
	// clock divider instance
	clk_div #(.PERIOD_OUT(3)) clk_div_inst(
		.clk_out (clk_w),
		.clk_led (clk_led),
		.clk_in  (clk_in)
		);

	// seq_101 instance
	seq_0110 seq_0110_inst(
	.out 	(out),
	.state(state_w),
	.in	(in),
	.clk	(clk_w),
	.rst_n(rst_n)
	);
	
	bcd_2d bcd_2d(
		.hex_1s(hex_1s),
		.bcd_in(state_w)
	);
	
	
	
endmodule