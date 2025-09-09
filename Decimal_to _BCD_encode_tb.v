`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/09/2025 11:20:50 PM
// Design Name: 
// Module Name: Decimal_to _BCD_encode_tb
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////

module Decimal_to_BCD_encode_tb();
reg  [9:0] D_tb;
wire [3:0] Y_dut;
reg  [3:0] Y_expected;

Decimal_to_BCD_encode DUT(
                     .D(D_tb),
					 .Y(Y_dut)
 
);

integer i;
initial
 begin 
    for(i=0 ; i < 1000 ; i = i + 1)
	   begin
	    D_tb=$random;
		case(D_tb)
            10'd1  :Y_expected=4'b0000;
			10'd2  :Y_expected=4'b0001;
			10'd4  :Y_expected=4'b0010;
			10'd8  :Y_expected=4'b0011;
			10'd16 :Y_expected=4'b0100;
			10'd32 :Y_expected=4'b0101; 
			10'd64 :Y_expected=4'b0110; 
			10'd128:Y_expected=4'b0111; 
			10'd256:Y_expected=4'b1000; 
			10'd512:Y_expected=4'b1001;
	        default:Y_expected=4'b0000;
        endcase 
		#10;		
		
		 if(Y_dut != Y_expected)
	   begin 
	    $display("Error");
		$stop;
		end 
      end
       $stop;	
 end 

initial $monitor("D_tb = %b,Y_dut = %b,Y_expected = %b",D_tb,Y_dut,Y_expected);
endmodule 