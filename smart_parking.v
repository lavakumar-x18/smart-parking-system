`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 19.12.2026 15:19:16
// Design Name: 
// Module Name: smart_parking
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


module smart_parking(
input clk,
input reset,
input entry,
input exit_car,
output reg[3:0] occupied,
output wire[3:0] available,
output wire full,
output wire empty
);
parameter CAPACITY = 4'd8;
always @(posedge clk) begin
if(reset)
occupied <=4'd0;
else if (entry && !exit_car) begin 
if (occupied < CAPACITY)
occupied <= occupied+1'b1;
end 
else if (exit_car && !entry)  begin 
if (occupied > 0)
occupied <= occupied - 1'b1;
end 
end 
assign available = CAPACITY - occupied;
assign full = (occupied == CAPACITY);
assign empty = (occupied == 0);

endmodule
