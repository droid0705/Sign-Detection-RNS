module RNS_DETECTSIGN_MRC_16 #(
parameter [17:0] M=18'b100101000011100000,
parameter [16:0] Mdel2=17'b10010100001110000,
parameter [4:0] m2 = 5'd17,
parameter [4:0] m3 = 5'd31,
parameter [5:0] m4 = 6'd32
)(
input [3:0] x1,
input [4:0] x2,
input [4:0] x3,
input [4:0] x4,
output y
);
wire [7:0] p2_1,p2_2,p2_3,p2_4,p2_5,s2_1,c2_1,s2_2,c2_2,s2_3,c2_3,S2;
wire [4:0] a2;
wire [9:0] p3_1,p3_2,p3_3,p3_4,p3_5,p3_6,p3_7,s3_1,c3_1,s3_2,c3_2,s3_3,c3_3,s3_4,c3_4,s3_5,c3_5,S3;
wire [4:0] a3;
wire [10:0] p4_1,p4_2,p4_3,p4_4,p4_5,p4_6,p4_7,p4_8,s4_1,c4_1,s4_2,c4_2,s4_3,c4_3,s4_4,c4_4,s4_5,c4_5,s4_6,c4_6,S4;
wire [4:0] a4;
wire [17:0] pX_1,pX_2,pX_3,pX_4,pX_5,pX_6,pX_7,pX_8,sX_1,cX_1,sX_2,cX_2,sX_3,cX_3,sX_4,cX_4,sX_5,cX_5,sX_6,cX_6,x;

assign p2_1 = {1'b0,x1[3],x2[4],x2[3],x2[2],x2[1],x2[0],x1[0]};
assign p2_2 = {2'b0,x1[3],x1[3],x1[3],x1[2],x1[1],1'b0};
assign p2_3 = {2'b0,x1[2],x1[2],x1[2],x1[1],x1[0],1'b0};
assign p2_4 = {3'b0,x1[1],x1[1],x1[0],2'b0};
assign p2_5 = {4'b0,x1[0],3'b0};
CSA_mod_2n #(8) csa2_1 (p2_1,p2_2,p2_3,s2_1,c2_1);
CSA_mod_2n #(8) csa2_2 (p2_4,p2_5,s2_1,s2_2,c2_2);
CSA_mod_2n #(8) csa2_3 (c2_1,s2_2,c2_2,s2_3,c2_3);
KSA_mod_2n #(8) ksa2 (s2_3,c2_3,S2);
assign a2 = S2 % m2;

assign p3_1 = {1'b0,a2[4],x3[4],x3[4],x3[4],x3[4],x3[3],x3[2],x3[1],x3[0]};
assign p3_2 = {2'b0,x1[3],x3[3],x3[3],x3[3],x3[2],x3[1],x3[0],1'b0};
assign p3_3 = {2'b0,a2[3],x1[2],x3[2],x3[2],x3[1],x3[0],2'b0};
assign p3_4 = {3'b0,a2[4],x1[1],x3[1],x3[0],a2[0],2'b0};
assign p3_5 = {3'b0,a2[2],a2[3],x1[0],a2[1],3'b0};
assign p3_6 = {4'b0,a2[1],a2[2],4'b0};
assign p3_7 = {5'b0,a2[0],4'b0};
CSA_mod_2n #(10) csa3_1 (p3_1,p3_2,p3_3,s3_1,c3_1);
CSA_mod_2n #(10) csa3_2 (p3_4,p3_5,p3_6,s3_2,c3_2);
CSA_mod_2n #(10) csa3_3 (p3_7,s3_1,c3_1,s3_3,c3_3);
CSA_mod_2n #(10) csa3_4 (s3_2,c3_2,s3_3,s3_4,c3_4);
CSA_mod_2n #(10) csa3_5 (c3_3,s3_4,c3_4,s3_5,c3_5);
KSA_mod_2n #(10) ksa3 (s3_5,c3_5,S3);
assign a3 = S3 % m3;

assign p4_1 = {2'b0,x4[4],x4[3],x4[4],x4[4],x4[4],x4[3],x4[2],x4[1],x4[0]};
assign p4_2 = {2'b0,a2[4],a2[3],x4[2],x4[3],x4[3],x4[2],x4[1],x4[0],x1[0]};
assign p4_3 = {4'b0,x1[3],x4[1],x4[2],x4[1],x4[0],x1[1],a2[0]};
assign p4_4 = {4'b0,a2[2],x1[2],x4[0],x1[3],x1[2],a2[1],a3[0]};
assign p4_5 = {5'b0,a2[1],x1[1],x1[0],a2[2],a3[1],1'b0};
assign p4_6 = {6'b0,a2[4],a2[3],a3[2],2'b0};
assign p4_7 = {6'b0,a2[0],a3[3],3'b0};
assign p4_8 = {6'b0,a3[4],4'b0};
CSA_mod_2n #(11) csa4_1 (p4_1,p4_2,p4_3,s4_1,c4_1);
CSA_mod_2n #(11) csa4_2 (p4_4,p4_5,p4_6,s4_2,c4_2);
CSA_mod_2n #(11) csa4_3 (p4_7,p4_8,s4_1,s4_3,c4_3);
CSA_mod_2n #(11) csa4_4 (c4_1,s4_2,c4_2,s4_4,c4_4);
CSA_mod_2n #(11) csa4_5 (s4_3,c4_3,s4_4,s4_5,c4_5);
CSA_mod_2n #(11) csa4_6 (c4_4,s4_5,c4_5,s4_6,c4_6);
KSA_mod_2n #(11) ksa4 (s4_6,c4_6,S4);
assign a4 = S4 % m4;

assign pX_1 = {1'b0,a4[4],a4[3],a4[2],a4[4],a4[3],a3[4],a3[3],a3[2],a3[4],a2[4],a2[3],a2[2],a2[4],x1[3],x1[2],x1[1],x1[0]};
assign pX_2 = {4'b0,a4[1],a4[0],a4[4],a4[3],a4[2],a3[1],a3[4],a3[3],a3[2],a2[1],a2[3],a2[2],a2[1],a2[0]};
assign pX_3 = {6'b0,a4[2],a4[1],a4[0],a4[1],a3[3],a3[2],a3[1],a3[4],a2[0],a3[2],a3[1],a3[0]};
assign pX_4 = {10'b0,a3[0],a4[4],a4[4],a3[1],a3[3],a4[2],a4[1],a4[0]};
assign pX_5 = {10'b0,a4[0],1'b0,a4[3],a3[0],a3[0],a4[1],a4[0],1'b0};
assign pX_6 = {13'b0,a4[4],a4[3],a4[0],2'b0};
assign pX_7 = {13'b0,a4[3],a4[2],3'b0};
assign pX_8 = {13'b0,a4[2],a4[1],3'b0};
CSA_mod_2n #(18) csaX_1 (pX_1,pX_2,pX_3,sX_1,cX_1);
CSA_mod_2n #(18) csaX_2 (pX_4,pX_5,pX_6,sX_2,cX_2);
CSA_mod_2n #(18) csaX_3 (pX_7,pX_8,sX_1,sX_3,cX_3);
CSA_mod_2n #(18) csaX_4 (cX_1,sX_2,cX_2,sX_4,cX_4);
CSA_mod_2n #(18) csaX_5 (sX_3,cX_3,sX_4,sX_5,cX_5);
CSA_mod_2n #(18) csaX_6 (cX_4,sX_5,cX_5,sX_6,cX_6);
KSA_mod_2n #(18) ksaX (sX_6,cX_6,x);
assign y = (x < Mdel2) ? 1'b0 : 1'b1;
endmodule
