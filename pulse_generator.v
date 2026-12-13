`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 13.12.2026 20:25:17
// Design Name: 
// Module Name: pulse_generator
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



module pulse_generator #(
    parameter PULSE_DURATION = 3,
    parameter PULSE_PERIOD = 8
)(
    input clk,
    input reset,
    output reg pulse
);

    localparam WIDTH = (PULSE_PERIOD > 1) ?
                       $clog2(PULSE_PERIOD) : 1;

    reg [WIDTH-1:0] count;

    always @(posedge clk) begin
        if (reset) begin
            count <= 0;
            pulse <= 0;
        end
        else begin
            if (count == PULSE_PERIOD - 1)
                count <= 0;
            else
                count <= count + 1'b1;

            if (count < PULSE_DURATION)
                pulse <= 1'b1;
            else
                pulse <= 1'b0;
        end
    end

endmodule
