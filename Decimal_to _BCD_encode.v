
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/09/2025 11:20:37 PM
// Design Name: 
// Module Name: Decimal_to _BCD_encode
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
module Decimal_to_BCD_encode(
input  wire  [9:0] D,
output reg   [3:0] Y

);

always@(*)
 begin 
  case(D)
    10'd1  :Y=4'b0000;
	10'd2  :Y=4'b0001;
	10'd4  :Y=4'b0010;
	10'd8  :Y=4'b0011;
	10'd16 :Y=4'b0100;
    10'd32 :Y=4'b0101; 
	10'd64 :Y=4'b0110; 
	10'd128:Y=4'b0111; 
	10'd256:Y=4'b1000; 
	10'd512:Y=4'b1001;
	default:Y=4'b0000;
  endcase 
 end
endmodule
