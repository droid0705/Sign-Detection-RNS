module NEW_CRTF_16 #(
parameter n = 19
)(
input [3:0] x1,
input [4:0] x2,
input [4:0] x3,
input [4:0] x4,
output y
);
wire [18:0] p1,p2,p3,p4,p5,p6,p7,p8,p9,p10,p11,p12,p13,p14,s1,s2,s3,s4,s5,s6,s7,s8,s9,s10,s11,s12,c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12;
assign p1 = {x1[3],x1[2],x1[1],x1[0],x1[3],x1[3],x1[3],x1[2],x1[1],x1[0],x1[3],x1[3],x1[3],x1[2],x1[1],x1[0],x2[1],x2[0],x3[0]};
assign p2 = {x1[2],x1[1],x1[0],x2[3],x2[2],x1[2],x1[2],x1[1],x1[0],x2[3],x2[4],x1[2],x1[2],x1[1],x1[0],x2[2],x3[2],x3[1],1'b0};
assign p3 = {x1[1],x1[0],x2[4],x2[1],x2[0],x2[4],x1[1],x1[0],x2[4],x2[2],x2[2],x2[3],x1[1],x1[0],x2[3],x3[3],x3[1],x3[0],1'b0};
assign p4 = {x2[4],x2[3],x2[2],x2[0],x3[4],x2[1],x2[3],x2[4],x2[3],x2[0],x2[1],x2[1],x2[2],x2[4],x2[0],x3[2],x3[0],2'b0};
assign p5 = {x2[3],x2[2],x2[1],x3[4],x3[3],x3[4],x2[0],x2[2],x2[1],x3[4],x3[4],x2[0],x2[0],x2[1],x3[4],x3[1],3'b0};
assign p6 = {x2[1],x2[0],x3[4],x3[3],x3[2],x3[3],x3[3],x3[4],x3[4],x3[3],x3[3],x3[3],x3[4],x3[4],x3[3],4'b0};
assign p7 = {x3[4],x3[3],x3[2],x3[1],x3[0],x3[2],x3[2],x3[2],x3[3],x3[2],x3[2],x3[2],x3[2],x3[3],x3[2],4'b0};
assign p8 = {x3[3],x3[2],x3[1],x3[0],x4[0],x3[1],x3[1],x3[1],x3[1],x3[0],x3[1],x3[1],x3[1],x3[1],x3[0],4'b0};
assign p9 = {x3[2],x3[1],x3[0],x4[1],2'b0,x3[0],x3[0],x3[0],2'b0,x3[0],x3[0],x3[0],5'b0};
assign p10 = {x3[1],x3[0],x4[2],x4[0],15'b0};
assign p11 = {x4[4],x4[3],x4[1],16'b0};
assign p12 = {x4[3],x4[2],x4[0],16'b0};
assign p13 = {x4[2],x4[1],17'b0};
assign p14 = {x4[0],18'b0};

CSA_mod_2n #(19) csa1 (p1,p2,p3,s1,c1);
CSA_mod_2n #(19) csa2 (p4,p5,p6,s2,c2);
CSA_mod_2n #(19) csa3 (p7,p8,p9,s3,c3);
CSA_mod_2n #(19) csa4 (p10,p11,p12,s4,c4);
CSA_mod_2n #(19) csa5 (s1,c1,s2,s5,c5);
CSA_mod_2n #(19) csa6 (c2,s3,c3,s6,c6);
CSA_mod_2n #(19) csa7 (s4,c4,s5,s7,c7);
CSA_mod_2n #(19) csa8 (c5,s6,c6,s8,c8);
CSA_mod_2n #(19) csa9 (s7,c7,s8,s9,c9);
CSA_mod_2n #(19) csa10 (c8,s9,c9,s10,c10);
CSA_mod_2n #(19) csa11 (s10,c10,p13,s11,c11);
CSA_mod_2n #(19) csa12 (s11,c11,p14,s12,c12);
trunc_KSA_sign #(19) tksa1 (s12,c12,y);
endmodule