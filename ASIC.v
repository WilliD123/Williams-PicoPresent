module present_80_mod1sbox1 (
    input  wire [3:0] a,
    output wire [3:0] b
);
    wire a0 = a[0];
    wire a1 = a[1];
    wire a2 = a[2];
    wire a3 = a[3];
    
    assign b[0] = (a3 & a2 & a1) ^ (a3 & a1 & a0) ^ (a2 & a1 & a0) ^ (a2 & a3) ^ (a3 & a0) ^ (a2)^ (a1)  ^ 1'b1;
    assign b[1] = (a3 & a2 & a1) ^ (a3 & a2 & a0) ^ (a3 & a1 & a0) ^ (a2 & a1) ^ (a3) ^ (a2)^ (a1)  ^  (a0);
    assign b[2] = (a3 & a2 & a0) ^ (a3 & a1 & a0) ^ (a2 & a1 & a0) ^ (a3 & a2) ^ (a3 & a1) ^ (a2 & a0) ^ (a1) ^ (a0) ^ 1'b1;
    assign b[3] = (a3 & a2 & a1) ^ (a3 & a2 & a0) ^ (a3 & a1) ^ (a2 & a1) ^ (a3) ^ (a1) ^ (a0) ^ 1'b1;
    
endmodule

module present_80_SboxLayer (
    input  wire [63:0] a_all,
    output wire [63:0] b_all
);

present_80_mod1sbox1 sbox_instances [15:0] (
   .a(a_all),
   .b(b_all)
);

endmodule

module present_80_mod_2_Permutation (
    input  wire [63:0] a,
    output wire [63:0] b
);

    assign b[63] = a[63]; assign b[62] = a[47]; assign b[61] = a[31]; assign b[60] = a[15];
    assign b[59] = a[62]; assign b[58] = a[46]; assign b[57] = a[30]; assign b[56] = a[14];
    assign b[55] = a[61]; assign b[54] = a[45]; assign b[53] = a[29]; assign b[52] = a[13];
    assign b[51] = a[60]; assign b[50] = a[44]; assign b[49] = a[28]; assign b[48] = a[12];
    assign b[47] = a[59]; assign b[46] = a[43]; assign b[45] = a[27]; assign b[44] = a[11];
    assign b[43] = a[58]; assign b[42] = a[42]; assign b[41] = a[26]; assign b[40] = a[10];
    assign b[39] = a[57]; assign b[38] = a[41]; assign b[37] = a[25]; assign b[36] = a[9];
    assign b[35] = a[56]; assign b[34] = a[40]; assign b[33] = a[24]; assign b[32] = a[8];
    assign b[31] = a[55]; assign b[30] = a[39]; assign b[29] = a[23]; assign b[28] = a[7];
    assign b[27] = a[54]; assign b[26] = a[38]; assign b[25] = a[22]; assign b[24] = a[6];
    assign b[23] = a[53]; assign b[22] = a[37]; assign b[21] = a[21]; assign b[20] = a[5];
    assign b[19] = a[52]; assign b[18] = a[36]; assign b[17] = a[20]; assign b[16] = a[4];
    assign b[15] = a[51]; assign b[14] = a[35]; assign b[13] = a[19]; assign b[12] = a[3];
    assign b[11] = a[50]; assign b[10] = a[34]; assign b[9] = a[18];  assign b[8] = a[2];
    assign b[7]  = a[49]; assign b[6]  = a[33]; assign b[5] = a[17];  assign b[4] = a[1];
    assign b[3]  = a[48]; assign b[2]  = a[32]; assign b[1] = a[16];  assign b[0] = a[0];

endmodule

module present_80_module_3_KeyDerivation (
    input wire [79:0] a,
    input wire clk,
    output wire [60:0] Top_key,
    output wire [79:0] Real_key,
    output wire [18:0] Bottom_key
);
   assign Top_key = a[79:19];
   assign Bottom_key = a[18:0];
   assign Real_key = {Bottom_key, Top_key};
endmodule

module present_80_module_3_KeyDerivation_1 (
    input wire [79:0] Real_key,
    output wire [3:0] Out_S_box,
    output wire [79:0] S_Boxed

);
    present_80_mod1sbox1 my_key_sbox (
    .a(Real_key[79:76]),  
    .b(Out_S_box)        
    );
    assign S_Boxed = {Out_S_box, Real_key[75:0]};
endmodule

module present_80_module_3_KeyDerivation_2 (
    input wire [79:0] S_Boxed,
    output reg [4:0] Rcounter,
    output wire [79:0] final_round,
    input wire clk,
    input wire reset
);

    wire [59:0] part_1; 
    wire [4:0]  part_2; 
    wire [14:0] part_3; 
    wire [4:0]  XORed;  

always @(posedge clk) begin
    if (reset) begin
    Rcounter <= 5'd1;
    end
    else 
    Rcounter <= (Rcounter == 5'd31) ? Rcounter : Rcounter + 1'b1;
end
    assign part_1 = S_Boxed[79:20];
    assign part_2 = S_Boxed[19:15];
    assign part_3 = S_Boxed[14:0];
    assign XORed = part_2 ^ Rcounter;
    assign final_round = {part_1, XORed, part_3};
endmodule

module present_80_unrolled (
    input  wire [63:0] data_i,
    input  wire [79:0] key_i,
    output wire [63:0] data_o 
);

    wire [63:0] round_state [0:31];
    wire [79:0] round_key   [0:31];

    assign round_state[0] = data_i;
    assign round_key[0]   = key_i;

    genvar i;
    generate
    for (i = 0; i < 31; i = i + 1) begin : round_loop
    
    wire [63:0] xor_out;
    wire [63:0] sbox_out;
    

    assign xor_out = round_state[i] ^ round_key[i][79:16];
    
    present_80_SboxLayer sbox_inst (
    .a_all(xor_out),
    .b_all(sbox_out)
    );

    present_80_mod_2_Permutation perm_inst (
    .a(sbox_out),
    .b(round_state[i+1])
    );

    wire [79:0] rotated_key;
    wire [3:0]  sbox_key_out;

    assign rotated_key = {round_key[i][18:0], round_key[i][79:19]};
    
    present_80_mod1sbox1 key_sbox_inst (
    .a(rotated_key[79:76]),
    .b(sbox_key_out)
    
   );

    assign round_key[i+1] = {
    sbox_key_out,
    rotated_key[75:20],
    rotated_key[19:15] ^ 5'(i+1),
    rotated_key[14:0]
    };

    end
    endgenerate

    assign data_o = round_state[31] ^ round_key[31][79:16];

endmodule

