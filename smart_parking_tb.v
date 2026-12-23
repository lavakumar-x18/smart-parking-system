`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 19.12.2026 15:37:24
// Design Name: 
// Module Name: smart_parking_tb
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


module smart_parking_tb;
reg clk = 0;
reg reset ;
reg entry;
reg exit_car;
wire [3:0] occupied;
wire [3:0] available;
wire full;
wire empty;

smart_parking dut(
.clk(clk),
.reset(reset),
.entry(entry),
.exit_car(exit_car),
.occupied(occupied),
.available(available),
.full(full),
.empty(empty)
);
always #5 clk =~clk;
initial begin 
reset=1;
entry=0;
exit_car=0;
#20 reset =0;
entry =1;
#30 entry=0;
#10 exit_car=1;
#10 exit_car=0;
#10 entry =1;
#80 entry =0;
#10 entry=1;
exit_car=1;
#10 entry=0;
exit_car=0;
#10 exit_car=1;
#100 exit_car=0;
#20 $finish;
end 
endmodule
