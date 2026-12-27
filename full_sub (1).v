`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// Create Date: 09/20/2026 10:46:28 AM
// Module Name: full_sub
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module one_bit_sub (
    input a, b,
    input bin,
    output diff,
    output bout
    );
    
    
    assign diff = a ^ b ^ bin; 
    //assign bout = (~a & bin) | (~a & b) | (b & bin);
    assign bout = (~a & b) | (~(a^ b) & bin);
    
endmodule


module full_sub (
    input wire[3:0] A, B,
    input wire bin,
    output wire[3:0] diff,
    output wire bout
    );
    
    wire bout1, bout2, bout3;
    
    one_bit_sub fs0(.a(A[0]), .b(B[0]), .bin(bin), .diff(diff[0]), .bout(bout1));
    one_bit_sub fs1(.a(A[1]), .b(B[1]), .bin(bout1), .diff(diff[1]), .bout(bout2));
    one_bit_sub fs2(.a(A[2]), .b(B[2]), .bin(bout2), .diff(diff[2]), .bout(bout3)); 
    one_bit_sub fs3(.a(A[3]), .b(B[3]), .bin(bout3), .diff(diff[3]), .bout(bout));
      
endmodule


