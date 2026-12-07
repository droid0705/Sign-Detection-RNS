module first_stage_prefix(
    input t1,
    input t2,
    output h,
    output g,
    output p
    );
    assign h = t1 ^ t2;
    assign g = t1 & t2;
    assign p = t1 | t2;
endmodule

module trunc_first_stage_prefix(
    input t1,
    input t2,
    output g,
    output p
    );
    assign g = t1 & t2;
    assign p = t1 | t2;
endmodule

module second_stage_prefix(
    input g1,
    input p1,
    input g2,
    input p2,
    output g,
    output p
    );
    assign g = g1 | (p1 & g2);
    assign p = p1 & p2;
endmodule

module third_stage_prefix(
    input c,
    input h,
    output s
    );
    assign s = h ^ c;
endmodule

//module KSA #(
//    parameter n = 2
//) (
//    input wire [n-1:0] t1,
//    input wire [n-1:0] t2,
//    output wire [n:0] sum    
//    );
//    wire [n-1:0] h;
//    wire [n-1:0] g;
//    wire [n-1:0] p;
//    reg [n-1:0] g1;
//    reg [n-1:0] p1;
//    reg [n-1:0] g2;
//    reg [n-1:0] p2;
//    genvar i;
//    generate
//    for (i=0;i<n;i=i+1) begin
//        first_stage_prefix s1 (t1[i],t2[i],h[i],g[i],p[i]);
//    end
//    endgenerate;
//    integer k = 1;
//    initial begin
//        g2 = g;
//        p2 = p;
//        while (k < n) begin 
//           g1 = g2;
//           p1 = p2;
//           for (integer j=n-1;j<=k;j=j-1) begin : a1
//              g2[j] = g1[j] | (p1[j] & g1[j-k]);
//              p2[j] = p1[j] & p1[j-k];
//           end
//           k = k * 2;
//        end    
//    end
////    assign g = g2;
//    generate
//    for (i=1;i<n;i=i+1) begin
//        third_stage_prefix s3 (h[i],g2[i-1],sum[i]);
//    end
//    endgenerate;
//    assign sum[0] = h[0];
//    assign sum[n] = g2[n-1];
//endmodule
    
module KSA_mod_2n #(
    parameter n = 2
) (
    input wire [n-1:0] t1,
    input wire [n-1:0] t2,
    output wire [n-1:0] sum    
    );
    reg [n-1:0] h;
    reg [n-1:0] g;
    reg [n-1:0] p;
    reg [n-1:0] res;
    always @ (*) begin : proc
            integer i,j,k;
            for (i = 0; i <= n-1; i = i+1) begin
                h[i] = t1[i] ^ t2[i];
                g[i] = t1[i] & t2[i];
                p[i] = t1[i] | t2[i];
            end
			for (j = 0; j <= $clog2(n)-1; j = j+1) begin
                for (k = n-1; k >= 2**j; k = k-1) begin
                    g[k] = g[k] | (p[k] & g[k-2**j]);
                    p[k] = p[k] & p[k-2**j];
                end
            end
            for (i = 1; i <= n-1; i = i+1) begin
                res[i] = h[i] ^ g[i-1];
            end
            res[0] = h[0];
        end 
        assign sum = res;
endmodule

module trunc_KSA_sign #(
   parameter n = 2
) (
   input wire [n-1:0] t1,
   input wire [n-1:0] t2,
   output wire sign   
   );
   wire h;
   wire [n-1:0] g;
   wire [n-1:0] p;
   reg [n-1:0] g1;
   reg [n-1:0] p1;
   reg [n-1:0] g2;
   reg [n-1:0] p2;
   genvar i;
   integer m, j;
   integer k = 1;
   generate
   for (i=0;i<n-1;i=i+1) begin
       trunc_first_stage_prefix #() s1 (t1[i],t2[i],g[i],p[i]);
   end
   endgenerate;
   assign h = t1[n-1] ^ t2[n-1];
   always @* begin
      g2 = g;
      p2 = p;
      for (m=0;m<$clog2(n-1);m=m+1) begin
        g1 = g2;
        p1 = p2;
           for (j=n-2;j>2**(m)-1;j=j-1) begin
            if ((n-2) % (2*(2**(m))) == j % (2*(2**(m)))) begin
              g2[j] = g1[j] | (p1[j] & g1[j-(2**(m))]);
              p2[j] = p1[j] & p1[j-(2**(m))];
            end
           end
    end    
end
   assign sign = h ^ g2[n-2];
endmodule

//module EAC_KSA #(
//    parameter n = 2
//) (
//    input wire [n-1:0] t1,
//    input wire [n-1:0] t2,
//    output wire [n-1:0] sum    
//    );
//    wire [n-1:0] h;
//    wire [n-1:0] g;
//    wire [n-1:0] p;
//    reg [n-1:0] g1;
//    reg [n-1:0] p1;
//    reg [n-1:0] g2;
//    reg [n-1:0] p2;
//    genvar i;
//    integer k = 1;
//    generate
//    for (i=0;i<n;i=i+1) begin
//        first_stage_prefix #() s1 (t1[i],t2[i],h[i],g[i],p[i]);
//    end
//    endgenerate;
//    initial begin
//        g2 = g;
//        p2 = p;
//        while (k < n) begin
//           assign g1 = g2;
//           assign p1 = p2;
//           for (integer j=0;j<k;j=j+1) begin :a1
//              g2[j] = g1[j] | (p1[j] & g1[j+n-k]);
//              p2[j] = p1[j] & p1[j+n-k];
//           end
//           for (integer l=n-1;l>k-1;l=l-1) begin :a2
//              g2[l] = g1[l] | (p1[l] & g1[l-k]);
//              p2[l] = p1[l] & p1[l-k];
//           end
//           k = k * 2;
//        end    
//    end
//    for (i=1;i<n;i=i+1) begin :a3
//        third_stage_prefix s3 (h[i],g2[i-1],sum[i]);
//    end
//    assign sum[0] = h[0] ^ g2[n-1];
//endmodule

module FA (
    input   op1,
    input   op2,
    input   carry_in,
    output  sum,
    output  carry_out
    );
    wire p = op1 ^ op2;
    assign sum = p ^ carry_in;
    assign carry_out = (op1 & op2)|(p & carry_in);
endmodule

module HA (
    input   op1,
    input   carry_in,
    output  sum,
    output  carry_out
    );
    assign sum = op1 ^ carry_in;
    assign carry_out = op1 & carry_in;
endmodule

module EAC_CSA #(
    parameter n = 3
) (
    input   [n-1:0] op1,
    input   [n-1:0] op2,
    input   [n-1:0] op3,
    output  [n-1:0] sum,
    output  [n-1:0] carry_out   );
    genvar i;
for (i = 0; i < n-1; i=i+1) begin 
    FA #() FA_1(
    .op1        (op1[i]),
    .op2        (op2[i]),
    .carry_in   (op3[i]),
    .sum        (sum[i]),
    .carry_out  (carry_out[i+1])
    );
end
    FA #() FA_2(
    .op1        (op1[n-1]),
    .op2        (op2[n-1]),
    .carry_in   (op3[n-1]),
    .sum        (sum[n-1]),
    .carry_out  (carry_out[0])
);
endmodule

module EAC_CPA #(
    parameter n = 2
) (
    input   [n-1:0] op1,
    input   [n-1:0] op2,
    output  [n-1:0] sum
    );
    wire [n:0]  carry_p;
    wire [n:0]  carry_s;
    wire [n-1:0]  p;
    genvar i;
    
    HA #() HA_1 (
    .op1       (op1[0]),
    .carry_in  (op2[0]),
    .sum       (p[0]),
    .carry_out (carry_p[1])
    );
for (i = 1; i < n; i=i+1) begin
    FA #() FA_1(
    .op1        (op1[i]),
    .op2        (op2[i]),
    .carry_in   (carry_p[i]),
    .sum        (p[i]),
    .carry_out  (carry_p[i+1])
    );
end
    HA #() HA_2(
    .op1       (p[0]),
    .carry_in  (carry_p[n]),
    .sum       (sum[0]),
    .carry_out (carry_s[1])
    );
    
for (i = 1; i < n-1; i=i+1) begin
    HA #() HA_3(
    .op1       (p[i]),
    .carry_in  (carry_s[i]),
    .sum       (sum[i]),
    .carry_out (carry_s[i+1])
    );
end

    assign sum[n-1] = p[n-1] ^ carry_s[n-1];

endmodule

module EAC_Inverse #(
    parameter n = 1
) (
    input   [n-1:0] i_numb,
    output  [n-1:0] o_numb
);
    genvar i;
for (i = 0; i < n; i=i+1) begin 
    assign o_numb[i] = ~i_numb[i];
end
endmodule


module CSA_mod_2n #(
    parameter n = 1
) (
    input [n-1:0] op1,
    input [n-1:0] op2,
    input [n-1:0] op3,
    output [n-1:0] sum,
    output [n-1:0] o_carry
);
wire [n:0] c;
assign c[0] = 0;
    genvar i;
for (i = 0; i < n; i=i+1) begin
    FA FA_1(
    .op1        (op1[i]),
    .op2        (op2[i]),
    .carry_in   (op3[i]),
    .sum        (sum[i]),
    .carry_out  (c[i+1])
    );
end
    assign o_carry = c[n-1:0];
endmodule


module CPA_mod_2n #(
    parameter n = 3
) (
    input  [n-1:0] op1,
    input  [n-1:0] op2,
    output [n-1:0] sum
);
    wire [n:0] carry;
    assign carry[0] = 0;
    HA HA_1(
    .op1       (op1[0]),
    .carry_in  (op2[0]),
    .sum       (sum[0]),
    .carry_out (carry[1])
    );
    genvar i;
for (i = 1; i < n; i=i+1) begin
    FA #() FA_1(
    .op1        (op1[i]),
    .op2        (op2[i]),
    .carry_in   (carry[i]),
    .sum        (sum[i]),
    .carry_out  (carry[i+1])
    );
end  
endmodule


module mod_2n_Inverse
#(
    parameter n = 1
) (
    input   [n-1:0] i_numb,
    output  [n-1:0] o_numb
);
    wire [n-1:1] carry;
    wire [n-1:0] inv;
    genvar i;
    
for (i = 0; i < n; i=i+1) begin
    assign inv[i] = ~i_numb[i];
end
    HA #() HA_1(
    .op1       (inv[0]),
    .carry_in  (1'b1),
    .sum       (o_numb[0]),
    .carry_out (carry[1])
    );
for (i = 1; i < n-1; i=i+1) begin
    HA #() HA_2(
    .op1       (inv[i]),
    .carry_in  (carry[i]),
    .sum       (o_numb[i]),
    .carry_out (carry[i+1])
    );   
    end

assign o_numb [n-1] = inv[n-1]^carry[n-1];
endmodule

module D_1_conv
(
    input i_num,
    input i_c,
    output o_num,
    output o_c
);
    assign o_num = i_num ^~ i_c;
    assign o_c = i_num | i_c;
endmodule


module D_1_Forward #(
    parameter n = 1
    )(
    input   [n:0] i_num,
    output  [n:0] o_num
    );
    wire [n-1:0] s;
    wire [n:0] c_conv;
    assign s[0] = ~i_num[0];
    assign c_conv[1] = i_num[0];
    genvar i;
        
    for (i = 1; i < n; i=i+1) begin
        D_1_conv #() con_1
     (
        .i_num  (i_num[i]),
        .i_c    (c_conv[i]),
        .o_num  (s[i]),
        .o_c    (c_conv[i+1])
    );
    end
    
    assign c_conv[0] = i_num[n] | c_conv[n];
    for (i = 0; i < n; i=i+1) begin
        assign o_num[i] = s[i] & c_conv[0];   
    end
    
    assign o_num[n] = ~c_conv[0];
    
endmodule

module CaS (
    input a,
    input b,
    input c,
    input d,
    output sign,
    output c_out
);
    assign sign = (a & b) ^ d;
    assign c_out = (a | b) ^ c;
endmodule

module FA_plus_Ds (
    input op1,
    input op2,
    input c_in,
    input dsi,
    output s,
    output dso,
    output c_out
    );
    wire p;
    assign p = op1^op2;
    assign s = p^c_in;
    assign dso = p & dsi;
    assign c_out = (op1 & op2) | (p & c_in);
endmodule

module HA_plus_Ds (
    input op1,
    input op2,
    output s,
    output dso,
    output c_out
    );
    wire p;
    assign p = op1^op2;
    assign s = p;
    assign dso = p;
    assign c_out = op1 & op2;
endmodule

module IEAC_CPA_w_sign #(
    parameter n = 1
    )(
    input [n:0] op1,
    input [n:0] op2,
    output [n:0] sum
    );
    wire [n:1] dsi;
    wire [n:0] s;
    wire [n:0] carry;
    wire [n-1:0] carry_2;
    genvar i;
    HA_plus_Ds #() HA_1(
    .op1 (op1[0]),
    .op2 (op2[0]),
    .s (s[0]),
    .dso (dsi[1]),
    .c_out (carry[1])
    );
    for (i = 1; i < n; i=i+1) begin
    FA_plus_Ds #() FA_1(
    .op1 (op1[i]),
    .op2 (op2[i]),
    .c_in (carry[i]),
    .dsi (dsi[i]),
    .s (s[i]),
    .dso (dsi[i+1]),
    .c_out (carry[i+1])
    );
    end
    CaS #() Cas_1 (
        .a (op1[n]),
        .b (op2[n]),
        .c (carry[n]),
        .d (dsi[n]),
        .sign (sum[n]),
        .c_out (carry[0])
    );  
    assign carry_2[0] = ~carry[0];
        for (i = 0; i < n-1; i=i+1) begin
    HA #() HA_2(
    .op1 (s[i]),
    .carry_in (carry_2[i]),
    .sum (sum[i]),
    .carry_out (carry_2[i+1])
    );
    end
    assign sum[n-1] = s[n-1]^carry_2[n-1];
endmodule

module D_1_Inverse#(
    parameter n = 1
    )(
    input [n:0] num,
    output [n:0] res
    );
    genvar i;
    for (i = 0; i < n; i=i+1) begin
        assign res[i] = ~(num[i] | num[n]);
    end
    assign res[n] = num[n];
endmodule

module IEAC_CSA #(
    parameter n = 1
    )(
    input [n-1:0] op1,
    input [n-1:0] op2,
    input [n-1:0] op3,
    output [n-1:0] sum,
    output [n-1:0] carry
    );
    genvar i;
    wire [n:0] c;
    for (i = 0; i < n; i=i+1) begin
        FA #() FA_1(
        .op1 (op1[i]),
        .op2 (op2[i]),
        .carry_in (op3[i]),
        .sum (sum[i]),
        .carry_out (c[i+1])
        );
    end
    assign carry [n-1:1] = c[n-1:1];
    assign carry [0] = ~c[n];
endmodule


module IEAC_CPA_wout_sign #(
    parameter n = 1
    )(
    input [n-1:0] op1,
    input [n-1:0] op2,
    output [n:0] sum
    );
    wire [n:1] dsi;
    wire [n:0] s;
    wire [n:0] carry;
    wire [n-1:0] carry_2;
    genvar i;
    HA_plus_Ds #() HA(
    .op1 (op1[0]),
    .op2 (op2[0]),
    .s (s[0]),
    .dso (dsi[1]),
    .c_out (carry[1])
    );
    for (i = 1; i < n; i=i+1) begin
    FA_plus_Ds#() FA(
    .op1 (op1[i]),
    .op2 (op2[i]),
    .c_in (carry[i]),
    .dsi (dsi[i]),
    .s (s[i]),
    .dso (dsi[i+1]),
    .c_out (carry[i+1])
    );
    end
    assign sum[n] = dsi[n];
    assign carry_2[0] = ~carry[n];
    for (i = 0; i < n-1; i=i+1) begin
        HA #() HA_2(
        .op1 (s[i]),
        .carry_in (carry_2[i]),
        .sum (sum[i]),
        .carry_out (carry_2[i+1])
        );
    end
    assign sum[n-1] = s[n-1]^carry_2[n-1];
endmodule


module D_1_Reverse #(
    parameter n = 1
    )(
    input [n:0] num,
    output [n:0] res
    );
    wire [n:1] c_conv;
    wire inverse;
    assign inverse = ~num[n];
    genvar i;
    HA #() HA_1(
    .op1 (num[0]),
    .carry_in (inverse),
    .sum (res[0]),
    .carry_out (c_conv[1])
    );
    for (i = 1; i < n; i=i+1) begin
        HA #() HA_2(
        .op1 (num[i]),
        .carry_in (c_conv[i]),
        .sum (res[i]),
        .carry_out (c_conv[i+1])
        );
    end
    assign res[n] = c_conv [n];
endmodule

//module BNS_RNS_2nm1 #(
//    parameter n = 1,
//    parameter k = 1)(
//    input [k-1:0] num,
//    output [n-1:0] res);
//    wire [n-1:0] tmp_1;
//    wire [n-1:0] tmp_2;
//    wire [n-1:0] tmp_3;
//    assign tmp_1 = num[n-1:0];
//    if (k < 2*n) begin
//        assign tmp_2[k-1-n:0] = num[k-1:n];
//        genvar i;
//        for (i = k; i<2*n; i=i+1) begin
//            assign tmp_2[i-n]= 'b0;
//        end
//    end
//    else begin
//        assign tmp_2 = num[2*n-1:n];
//    end
//    if (k/n >=3) begin
//        for (i = 3; i<k/n+1;i=i+1) begin
//            assign tmp_3 = num[n*i-1:(i-1)*n];
            
//        end
    
//    end

//endmodule






