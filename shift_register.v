`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/24/2025 05:45:15 PM
// Design Name: 
// Module Name: shift_register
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

////////////////////////Rgisters///////////////////
///////////////////////shift_register//////////////
module shift_register #(parameter N=4)
(
input     wire  clk,
input     wire  SI,   //serial input for register
output    wire  [N-1:0] q,
output    wire  SO   //serial output 

);
 reg [N-1:0]q_reg,q_next;
 
always@(posedge clk )								   
	begin
    q_reg<=q_next;
    end 	
								   
always@(*)  //list=SI,q_reg								   
	begin 
  //shfit right
  q_next={SI,q_reg[N-1:1]}; 


  //shift left 

 //  q_next={q_reg[N-2:0],SI};  

    end
	
assign SO=q_reg[0];
assign q=q_reg; 	

endmodule
