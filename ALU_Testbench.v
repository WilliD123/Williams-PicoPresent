module test_bench_four_bit_adder

reg [1:0] in11;
reg [1:0] in21;
reg [1:0] in12;
reg [1:0] in22;
reg [1:0] in13;
reg [1:0] in23;
reg [1:0] in14;
reg [1:0] in24;
wire out1;
wire out2;
wire out3;
wire out4;
wire out5;



    test_bench_four_bit_adder dut (
    .in11(in11),
    .in21(in21),
    .in12(in12),
    .in22(in22),
    .in13(in13),
    .in23(in23),
    .in14(in14),
    .in24(in24),
    .out1(out1),
    .out2(out2),
    .out3(out3),
    .out4(out4),
    .out5(out5),
    );

    in11 = 2'b0;
    in21 = 2'b0;
    in12 = 2'b0;
    in22 = 2'b0;
    in13 = 2'b0;
    in23 = 2'b0;
    in14 = 2'b0;
    in24 = 2'b0;

    #10

    in11 = 2'b1;
    in21 = 2'b1;
    in12 = 2'b1;
    in24 = 2'b1;

    #10

    in13 = 2'b1;
    in23 = 2'b1;
    in14 = 2'b1;

    #10

    $finish;

   end
endmodule