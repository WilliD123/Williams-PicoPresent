`default_nettype none
module top_module(
    input wire [1:0] in11,
    input wire [1:0] in21,
    input wire [1:0] in12,
    input wire [1:0] in22,
    input wire [1:0] in13,
    input wire [1:0] in23,
    input wire [1:0] in14,
    input wire [1:0] in24,
    output wire out1,
    output wire out2,
    output wire out3,
    output wire out4,
    output wire out5
    ); 
    
    wire w1, w2;
    wire w6, w7;
    wire w10, w11;
    wire w12, w13;
    wire w8, w9;
    wire w4, w5;
    
    assign out1 = in11[1] ^ in21[1];
    assign w1 = in11[0] & in21[0];
    assign w2 = in12[1] ^ in22[1];
    assign w4 = in12[0] & in22[0];
    assign out2 = w1 ^ w2;
    assign w5 = w1 & w2;
    assign w6 = w4 ^ w5;
    assign w7 = in13[1] ^ in23[1];
    assign w8 = in13[0] & in23[0];
    assign out3 = w7 ^ w6;
    assign w9 = w7 & w6;
    assign w10 = w9 | w8;
    assign w11 = in14[1] ^ in24[1];
    assign w12 = in14[0] & in24[0];
    assign out4 = w11 ^ w10;
    assign w13 = w11 | w10;
    assign out5 = w13 | w12;
    
endmodule

