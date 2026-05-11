
/*================================================

		         FSM_TIMER_DEMO

==================================================

Description:
 
 
Design Engineer:
 Caberoy, Adrian Miko A.
 
Date:
 11 May 2026
-------------------------------------------------*/

module timer_demo(State,timer,out,t,ovr,clk,rst_n);
 //ports
 input            t;
 input				ovr
 input            clk;
 input            rst_n;
 output reg       out;
 output reg [3:0]	timer;
 output reg [3:0] State;


 // state assignment
 localparam [3:0] S0= 4'b0000;
 localparam [3:0] S1= 4'b0001;
 localparam [3:0] S2= 4'b0010;
 localparam [3:0] S3= 4'b0011;
 reg [2:0] nxt;
 reg [2:0] pre;
 
 // input block 
 always @(t,pre)begin
	case(pre)
		S0: nxt = (t==2)? S0:S1;
		S1: nxt = (t==3)? S1:S2;
		S2: nxt = (t==2)? S2:S3;
		S3: nxt = ovr?    S3:S0;
		default: nxt = S0;
	endcase
 end
 
  
 // sequential block
 always @(posedge clk, negedge rst_n)begin
	assign text = t
 end
 
 // output block
 always @(pre)begin
	case(pre)
		S0: begin 
			out = 0;
			State = S0;
		    end
		S1: begin 
			out = 0;
			State = S1;
		    end
		S2: begin 
			out = 0;
 			State = S2;
		    end
		S3: begin 
			out = 1;
			State = S3;
		    end
		default: begin
			 out = 0;
			 State = S0;
		    end
	endcase
 end
endmodule