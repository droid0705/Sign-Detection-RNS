module RNS_DETECTSIGN_CRT_16 #(
parameter [17:0] M=18'b100101000011100000,
parameter [16:0] Mdel2=17'b10010100001110000
)(
input [3:0] x1,
input [4:0] x2,
input [4:0] x3,
input [4:0] x4,
output y
);
wire [22:0] p1,p2,p3,p4,p5,p6,p7,p8,p9,p10,p11,s1,s2,s3,s4,s5,s6,s7,s8,s9,c1,c2,c3,c4,c5,c6,c7,c8,c9,XM;
wire [17:0] x;
assign p1 = {2'b0,x3[4],x1[3],x1[2],x1[1],x1[0],x2[3],x2[2],x1[3],x1[3],x1[3],x1[3],x1[2],x1[1],x1[0],x2[0],x3[0],x4[4],x4[3],x4[2],x4[1],x4[0]};
assign p2 = {2'b0,x4[4],x2[4],x2[4],x2[3],x2[4],x2[1],x2[0],x2[1],x1[2],x1[2],x1[2],x1[1],x1[0],x2[1],x3[1],x4[0],5'b0};
assign p3 = {3'b0,x3[3],x2[3],x2[2],x2[2],x2[0],x3[4],x3[4],x2[4],x1[1],x1[1],x1[0],x2[2],x3[2],x3[0],6'b0};
assign p4 = {3'b0,x4[4],x3[2],x3[1],x2[1],x3[4],x3[3],x3[3],x2[0],x2[3],x1[0],x2[3],x2[0],x3[1],x4[1],6'b0};
assign p5 = {3'b0,x4[3],x4[3],x4[4],x3[4],x3[3],x3[2],x3[2],x3[3],x3[4],x2[4],x2[1],x3[3],x3[0],7'b0};
assign p6 = {4'b0,x4[2],x4[2],x3[0],x4[4],x4[3],x3[1],x3[2],x3[2],x2[2],x3[4],x3[2],x4[2],7'b0};
assign p7 = {5'b0,x4[1],x4[3],x4[2],x4[1],x4[4],x3[1],x3[1],x3[4],x3[3],x3[1],8'b0};
assign p8 = {6'b0,x4[1],x4[0],1'b0,x4[2],x3[0],x3[0],x3[3],x3[2],x4[3],8'b0};
assign p9 = {6'b0,x4[0],2'b0,x4[0],x4[3],x4[2],x3[1],x3[0],9'b0};
assign p10 = {10'b0,x4[1],x4[0],x3[0],x4[4],9'b0};
assign p11 = {12'b0,x4[1],x4[0],9'b0};

CSA_mod_2n #(23) csa1 (p1,p2,p3,s1,c1);
CSA_mod_2n #(23) csa2 (p4,p5,p6,s2,c2);
CSA_mod_2n #(23) csa3 (p7,p8,p9,s3,c3);
CSA_mod_2n #(23) csa4 (s1,c1,s2,s4,c4);
CSA_mod_2n #(23) csa5 (c2,s3,c3,s5,c5);
CSA_mod_2n #(23) csa6 (s4,c4,s5,s6,c6);
CSA_mod_2n #(23) csa7 (c5,s6,c6,s7,c7);
CSA_mod_2n #(23) csa8 (s7,c7,p10,s8,c8);
CSA_mod_2n #(23) csa9 (s8,c8,p11,s9,c9);
KSA_mod_2n #(23) ksa1 (s9,c9,XM);
assign x = XM % M;
assign y = (x < Mdel2) ? 1'b0 : 1'b1;
endmodule