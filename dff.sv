`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02.07.2026 12:40:04
// Design Name: 
// Module Name: dff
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


module dff(dff_if vif
);

always@(posedge vif.clk or negedge vif.rst) begin
    if(!vif.rst) vif.dout <= 0;
    else vif.dout <= vif.din; 
end
endmodule

interface dff_if;
    logic clk;
    logic rst;
    logic din;
    logic dout;
  
  clocking cb @(posedge clk);
    default input #1step output #0;
    output rst;
    output din;
    input dout;
  endclocking
    
endinterface
