`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/04/2026 04:15:08 PM
// Design Name: 
// Module Name: lab3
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

module lab3 (
    input  wire       clk,
    input  wire [3:0] val3,
    input  wire [3:0] val2,
    input  wire [3:0] val1,
    input  wire [3:0] val0,
    output wire       an3,
    output wire       an2,
    output wire       an1,
    output wire       an0,
    output wire       ca,
    output wire       cb,
    output wire       cc,
    output wire       cd,
    output wire       ce,
    output wire       cf,
    output wire       cg,
    output wire       dp
);

    // dp not used (active-low off)
    assign dp = 1'b1;

    // refresh counter (100 MHz -> multiplex select)
    reg [15:0] cnt = 16'd0;
    always @(posedge clk) begin
        cnt <= cnt + 16'd1;
    end

    wire [1:0] sel = cnt[15:14];   // rotates through 0,1,2,3

    // active-low anode enable (only one digit ON at a time)
    assign an0 = (sel == 2'b00) ? 1'b0 : 1'b1;
    assign an1 = (sel == 2'b01) ? 1'b0 : 1'b1;
    assign an2 = (sel == 2'b10) ? 1'b0 : 1'b1;
    assign an3 = (sel == 2'b11) ? 1'b0 : 1'b1;

    // choose which input nibble to display
    wire [3:0] x =
        (sel == 2'b00) ? val0 :
        (sel == 2'b01) ? val1 :
        (sel == 2'b10) ? val2 :
                         val3;

    // decode to segments (active-low)
    reg [6:0] seg7;   // {a,b,c,d,e,f,g} active-low
    always @(*) begin
        case (x)
            4'h0: seg7 = 7'b0000001;
            4'h1: seg7 = 7'b1001111;
            4'h2: seg7 = 7'b0010010;
            4'h3: seg7 = 7'b0000110;
            4'h4: seg7 = 7'b1001100;
            4'h5: seg7 = 7'b0100100;
            4'h6: seg7 = 7'b0100000;
            4'h7: seg7 = 7'b0001111;
            4'h8: seg7 = 7'b0000000;
            4'h9: seg7 = 7'b0000100;
            4'hA: seg7 = 7'b0001000;
            4'hB: seg7 = 7'b1100000; // b
            4'hC: seg7 = 7'b0110001;
            4'hD: seg7 = 7'b1000010; // d
            4'hE: seg7 = 7'b0110000;
            4'hF: seg7 = 7'b0111000;
            default: seg7 = 7'b1111111;
        endcase
    end

    // drive segment outputs
    assign {ca, cb, cc, cd, ce, cf, cg} = seg7;

endmodule
