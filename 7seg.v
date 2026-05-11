module bcd_2d(hex_10s,hex_1s,bcd_in);
//ports
input [2:0] bcd_in;
output [0:6] hex_10s;
output [0:6] hex_1s;

reg [14:0] b = 15'b0;
wire [3:0] bcd_10s;
wire [3:0] bcd_1s;

always @(bcd_in) begin
	b = 15'b0;
	b[7:0] = bcd_in;

	repeat(7) begin
	if(b[14:11] >= 4'd5) b[14:11] = b [14:11] + 4'd3;

	if(b[10:7] >= 4'd5) b[10:7] = b [10:7] + 4'd3;

	b = b<<1;
  end
end

assign bcd_10s = b[14:11];
assign bcd_1s = b[10:7];

assign hex_10s = leds(bcd_10s);
assign hex_1s = leds(bcd_1s);

function [0:6] leds;
input	 [3:0] bcd; 
 begin 
  case(bcd)
	4'd0: leds = 7'b1111110;
	4'd1: leds = 7'b0110000;
	4'd2: leds = 7'b1101101;
	4'd3: leds = 7'b1111001;
	4'd4: leds = 7'b0110011;
	4'd5: leds = 7'b1011011;
	4'd6: leds = 7'b0011111;
	4'd7: leds = 7'b1110000;
	4'd8: leds = 7'b1111111;
	4'd9: leds = 7'b1110011;
     default: leds = 7'b0000001;
	endcase
      end
    endfunction

endmodule
