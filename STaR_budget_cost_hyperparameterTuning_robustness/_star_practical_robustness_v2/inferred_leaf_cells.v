// Auto-inferred simple standard-cell models for STaR practical robustness.
// These models are used only to make mapped netlists self-contained for
// name/interface perturbation experiments.

module ADDF_X1M_A9TH(A, B, CI, CO, S);
  input A, B, CI;
  output CO, S;
  assign CO = ((A & B) | (A & CI) | (B & CI));
  assign S = (A ^ B ^ CI);
endmodule

module ADDF_X1P4M_A9TH(A, B, CI, CO, S);
  input A, B, CI;
  output CO, S;
  assign CO = ((A & B) | (A & CI) | (B & CI));
  assign S = (A ^ B ^ CI);
endmodule

module ADDF_X2M_A9TH(A, B, CI, CO, S);
  input A, B, CI;
  output CO, S;
  assign CO = ((A & B) | (A & CI) | (B & CI));
  assign S = (A ^ B ^ CI);
endmodule

module ADDH_X1M_A9TH(A, B, CO, S);
  input A, B;
  output CO, S;
  assign CO = (A & B);
  assign S = (A ^ B);
endmodule

module AND2X1(IN1, IN2, Q);
  input IN1, IN2;
  output Q;
  assign Q = (IN1 & IN2);
endmodule

module AND2X1_RS(A, B, Y);
  input A, B;
  output Y;
  assign Y = (A & B);
endmodule

module AND2X2(IN1, IN2, Q);
  input IN1, IN2;
  output Q;
  assign Q = (IN1 & IN2);
endmodule

module AND2_X0P5M_A9TH(A, B, Y);
  input A, B;
  output Y;
  assign Y = (A & B);
endmodule

module AND2_X0P7M_A9TH(A, B, Y);
  input A, B;
  output Y;
  assign Y = (A & B);
endmodule

module AND2_X1(A1, A2, Z);
  input A1, A2;
  output Z;
  assign Z = (A1 & A2);
endmodule

module AND2_X11M_A9TH(A, B, Y);
  input A, B;
  output Y;
  assign Y = (A & B);
endmodule

module AND2_X1M_A9TH(A, B, Y);
  input A, B;
  output Y;
  assign Y = (A & B);
endmodule

module AND2_X1P4M_A9TH(A, B, Y);
  input A, B;
  output Y;
  assign Y = (A & B);
endmodule

module AND2_X2(A1, A2, Z);
  input A1, A2;
  output Z;
  assign Z = (A1 & A2);
endmodule

module AND2_X2M_A9TH(A, B, Y);
  input A, B;
  output Y;
  assign Y = (A & B);
endmodule

module AND2_X3M_A9TH(A, B, Y);
  input A, B;
  output Y;
  assign Y = (A & B);
endmodule

module AND2_X4M_A9TH(A, B, Y);
  input A, B;
  output Y;
  assign Y = (A & B);
endmodule

module AND2_X6M_A9TH(A, B, Y);
  input A, B;
  output Y;
  assign Y = (A & B);
endmodule

module AND3X1(IN1, IN2, IN3, Q);
  input IN1, IN2, IN3;
  output Q;
  assign Q = (IN1 & IN2 & IN3);
endmodule

module AND3X4(IN1, IN2, IN3, Q);
  input IN1, IN2, IN3;
  output Q;
  assign Q = (IN1 & IN2 & IN3);
endmodule

module AND3_X0P5M_A9TH(A, B, C, Y);
  input A, B, C;
  output Y;
  assign Y = (A & B & C);
endmodule

module AND3_X1M_A9TH(A, B, C, Y);
  input A, B, C;
  output Y;
  assign Y = (A & B & C);
endmodule

module AND4X1(IN1, IN2, IN3, IN4, Q);
  input IN1, IN2, IN3, IN4;
  output Q;
  assign Q = (IN1 & IN2 & IN3 & IN4);
endmodule

module AO1B2_X1P4M_A9TH(B0, B1, A0N, Y);
  input B0, B1, A0N;
  output Y;
  assign Y = (B0 & B1 & A0N);
endmodule

module AO1B2_X2M_A9TH(B0, B1, A0N, Y);
  input B0, B1, A0N;
  output Y;
  assign Y = (B0 & B1 & A0N);
endmodule

module AO1B2_X4M_A9TH(B0, B1, A0N, Y);
  input B0, B1, A0N;
  output Y;
  assign Y = (B0 & B1 & A0N);
endmodule

module AO21B_X0P5M_A9TH(A0, A1, B0N, Y);
  input A0, A1, B0N;
  output Y;
  assign Y = (A0 & A1 & B0N);
endmodule

module AO21B_X0P7M_A9TH(A0, A1, B0N, Y);
  input A0, A1, B0N;
  output Y;
  assign Y = (A0 & A1 & B0N);
endmodule

module AO21B_X1M_A9TH(A0, A1, B0N, Y);
  input A0, A1, B0N;
  output Y;
  assign Y = (A0 & A1 & B0N);
endmodule

module AO21B_X1P4M_A9TH(A0, A1, B0N, Y);
  input A0, A1, B0N;
  output Y;
  assign Y = (A0 & A1 & B0N);
endmodule

module AO21B_X2M_A9TH(A0, A1, B0N, Y);
  input A0, A1, B0N;
  output Y;
  assign Y = (A0 & A1 & B0N);
endmodule

module AO21X1(IN1, IN2, IN3, Q);
  input IN1, IN2, IN3;
  output Q;
  assign Q = (IN1 & IN2 & IN3);
endmodule

module AO21_X0P5M_A9TH(A0, A1, B0, Y);
  input A0, A1, B0;
  output Y;
  assign Y = (A0 & A1 & B0);
endmodule

module AO21_X0P7M_A9TH(A0, A1, B0, Y);
  input A0, A1, B0;
  output Y;
  assign Y = (A0 & A1 & B0);
endmodule

module AO21_X1M_A9TH(A0, A1, B0, Y);
  input A0, A1, B0;
  output Y;
  assign Y = (A0 & A1 & B0);
endmodule

module AO21_X2M_A9TH(A0, A1, B0, Y);
  input A0, A1, B0;
  output Y;
  assign Y = (A0 & A1 & B0);
endmodule

module AO221X1(IN1, IN2, IN3, IN4, IN5, Q);
  input IN1, IN2, IN3, IN4, IN5;
  output Q;
  assign Q = (IN1 & IN2 & IN3 & IN4 & IN5);
endmodule

module AO222X1(IN1, IN2, IN3, IN4, IN5, IN6, Q);
  input IN1, IN2, IN3, IN4, IN5, IN6;
  output Q;
  assign Q = (IN1 & IN2 & IN3 & IN4 & IN5 & IN6);
endmodule

module AO22X1(IN1, IN2, IN3, IN4, Q);
  input IN1, IN2, IN3, IN4;
  output Q;
  assign Q = (IN1 & IN2 & IN3 & IN4);
endmodule

module AO22_X0P7M_A9TH(A0, A1, B0, B1, Y);
  input A0, A1, B0, B1;
  output Y;
  assign Y = (A0 & A1 & B0 & B1);
endmodule

module AO22_X1M_A9TH(A0, A1, B0, B1, Y);
  input A0, A1, B0, B1;
  output Y;
  assign Y = (A0 & A1 & B0 & B1);
endmodule

module AOI211_X0P5M_A9TH(A0, A1, B0, C0, Y);
  input A0, A1, B0, C0;
  output Y;
  assign Y = ~((A0 & A1 & B0 & C0));
endmodule

module AOI211_X0P7M_A9TH(A0, A1, B0, C0, Y);
  input A0, A1, B0, C0;
  output Y;
  assign Y = ~((A0 & A1 & B0 & C0));
endmodule

module AOI211_X1M_A9TH(A0, A1, B0, C0, Y);
  input A0, A1, B0, C0;
  output Y;
  assign Y = ~((A0 & A1 & B0 & C0));
endmodule

module AOI21B_X1M_A9TH(A0, A1, B0N, Y);
  input A0, A1, B0N;
  output Y;
  assign Y = ~((A0 & A1 & B0N));
endmodule

module AOI21B_X2M_A9TH(A0, A1, B0N, Y);
  input A0, A1, B0N;
  output Y;
  assign Y = ~((A0 & A1 & B0N));
endmodule

module AOI21B_X3M_A9TH(A0, A1, B0N, Y);
  input A0, A1, B0N;
  output Y;
  assign Y = ~((A0 & A1 & B0N));
endmodule

module AOI21X1(IN1, IN2, IN3, QN);
  input IN1, IN2, IN3;
  output QN;
  assign QN = ~((IN1 & IN2 & IN3));
endmodule

module AOI21X1_RS(A0, A1, B0, Y);
  input A0, A1, B0;
  output Y;
  assign Y = ~((A0 & A1 & B0));
endmodule

module AOI21_X0P7M_A9TH(A0, A1, B0, Y);
  input A0, A1, B0;
  output Y;
  assign Y = ~((A0 & A1 & B0));
endmodule

module AOI21_X1(A1, A2, B, ZN);
  input A1, A2, B;
  output ZN;
  assign ZN = ~((A1 & A2 & B));
endmodule

module AOI21_X1M_A9TH(A0, A1, B0, Y);
  input A0, A1, B0;
  output Y;
  assign Y = ~((A0 & A1 & B0));
endmodule

module AOI21_X1P4M_A9TH(A0, A1, B0, Y);
  input A0, A1, B0;
  output Y;
  assign Y = ~((A0 & A1 & B0));
endmodule

module AOI21_X2(A1, A2, B, ZN);
  input A1, A2, B;
  output ZN;
  assign ZN = ~((A1 & A2 & B));
endmodule

module AOI21_X2M_A9TH(A0, A1, B0, Y);
  input A0, A1, B0;
  output Y;
  assign Y = ~((A0 & A1 & B0));
endmodule

module AOI21_X3M_A9TH(A0, A1, B0, Y);
  input A0, A1, B0;
  output Y;
  assign Y = ~((A0 & A1 & B0));
endmodule

module AOI21_X4M_A9TH(A0, A1, B0, Y);
  input A0, A1, B0;
  output Y;
  assign Y = ~((A0 & A1 & B0));
endmodule

module AOI21_X6M_A9TH(A0, A1, B0, Y);
  input A0, A1, B0;
  output Y;
  assign Y = ~((A0 & A1 & B0));
endmodule

module AOI221X1(IN1, IN2, IN3, IN4, IN5, QN);
  input IN1, IN2, IN3, IN4, IN5;
  output QN;
  assign QN = ~((IN1 & IN2 & IN3 & IN4 & IN5));
endmodule

module AOI221_X1M_A9TH(A0, A1, B0, B1, C0, Y);
  input A0, A1, B0, B1, C0;
  output Y;
  assign Y = ~((A0 & A1 & B0 & B1 & C0));
endmodule

module AOI222X1(IN1, IN2, IN3, IN4, IN5, IN6, QN);
  input IN1, IN2, IN3, IN4, IN5, IN6;
  output QN;
  assign QN = ~((IN1 & IN2 & IN3 & IN4 & IN5 & IN6));
endmodule

module AOI22X1(IN1, IN2, IN3, IN4, QN);
  input IN1, IN2, IN3, IN4;
  output QN;
  assign QN = ~((IN1 & IN2 & IN3 & IN4));
endmodule

module AOI22X1_RS(A0, A1, B0, B1, Y);
  input A0, A1, B0, B1;
  output Y;
  assign Y = ~((A0 & A1 & B0 & B1));
endmodule

module AOI22_X0P5M_A9TH(A0, A1, B0, B1, Y);
  input A0, A1, B0, B1;
  output Y;
  assign Y = ~((A0 & A1 & B0 & B1));
endmodule

module AOI22_X0P7M_A9TH(A0, A1, B0, B1, Y);
  input A0, A1, B0, B1;
  output Y;
  assign Y = ~((A0 & A1 & B0 & B1));
endmodule

module AOI22_X1(A1, A2, B1, B2, ZN);
  input A1, A2, B1, B2;
  output ZN;
  assign ZN = ~((A1 & A2 & B1 & B2));
endmodule

module AOI22_X1M_A9TH(A0, A1, B0, B1, Y);
  input A0, A1, B0, B1;
  output Y;
  assign Y = ~((A0 & A1 & B0 & B1));
endmodule

module AOI22_X2(A1, A2, B1, B2, ZN);
  input A1, A2, B1, B2;
  output ZN;
  assign ZN = ~((A1 & A2 & B1 & B2));
endmodule

module AOI22_X2M_A9TH(A0, A1, B0, B1, Y);
  input A0, A1, B0, B1;
  output Y;
  assign Y = ~((A0 & A1 & B0 & B1));
endmodule

module AOI22_X8M_A9TH(A0, A1, B0, B1, Y);
  input A0, A1, B0, B1;
  output Y;
  assign Y = ~((A0 & A1 & B0 & B1));
endmodule

module AOI2XB1_X0P7M_A9TH(A1N, A0, B0, Y);
  input A1N, A0, B0;
  output Y;
  assign Y = ~((A1N & A0 & B0));
endmodule

module AOI2XB1_X1M_A9TH(A1N, A0, B0, Y);
  input A1N, A0, B0;
  output Y;
  assign Y = ~((A1N & A0 & B0));
endmodule

module AOI2XB1_X2M_A9TH(A1N, A0, B0, Y);
  input A1N, A0, B0;
  output Y;
  assign Y = ~((A1N & A0 & B0));
endmodule

module AOI2XB1_X3M_A9TH(A1N, A0, B0, Y);
  input A1N, A0, B0;
  output Y;
  assign Y = ~((A1N & A0 & B0));
endmodule

module AOI2XB1_X4M_A9TH(A1N, A0, B0, Y);
  input A1N, A0, B0;
  output Y;
  assign Y = ~((A1N & A0 & B0));
endmodule

module AOI2XB1_X6M_A9TH(A1N, A0, B0, Y);
  input A1N, A0, B0;
  output Y;
  assign Y = ~((A1N & A0 & B0));
endmodule

module AOI31_X0P5M_A9TH(A0, A1, A2, B0, Y);
  input A0, A1, A2, B0;
  output Y;
  assign Y = ~((A0 & A1 & A2 & B0));
endmodule

module AOI31_X1M_A9TH(A0, A1, A2, B0, Y);
  input A0, A1, A2, B0;
  output Y;
  assign Y = ~((A0 & A1 & A2 & B0));
endmodule

module AOI32_X0P5M_A9TH(A0, A1, A2, B0, B1, Y);
  input A0, A1, A2, B0, B1;
  output Y;
  assign Y = ~((A0 & A1 & A2 & B0 & B1));
endmodule

module AOI32_X0P7M_A9TH(A0, A1, A2, B0, B1, Y);
  input A0, A1, A2, B0, B1;
  output Y;
  assign Y = ~((A0 & A1 & A2 & B0 & B1));
endmodule

module AOI32_X1M_A9TH(A0, A1, A2, B0, B1, Y);
  input A0, A1, A2, B0, B1;
  output Y;
  assign Y = ~((A0 & A1 & A2 & B0 & B1));
endmodule

module BUFH_X0P7M_A9TH(A, Y);
  input A;
  output Y;
  assign Y = A;
endmodule

module BUFH_X0P8M_A9TH(A, Y);
  input A;
  output Y;
  assign Y = A;
endmodule

module BUFH_X11M_A9TH(A, Y);
  input A;
  output Y;
  assign Y = A;
endmodule

module BUFH_X16M_A9TH(A, Y);
  input A;
  output Y;
  assign Y = A;
endmodule

module BUFH_X1M_A9TH(A, Y);
  input A;
  output Y;
  assign Y = A;
endmodule

module BUFH_X1P2M_A9TH(A, Y);
  input A;
  output Y;
  assign Y = A;
endmodule

module BUFH_X1P4M_A9TH(A, Y);
  input A;
  output Y;
  assign Y = A;
endmodule

module BUFH_X1P7M_A9TH(A, Y);
  input A;
  output Y;
  assign Y = A;
endmodule

module BUFH_X2M_A9TH(A, Y);
  input A;
  output Y;
  assign Y = A;
endmodule

module BUFH_X3M_A9TH(A, Y);
  input A;
  output Y;
  assign Y = A;
endmodule

module BUFH_X5M_A9TH(A, Y);
  input A;
  output Y;
  assign Y = A;
endmodule

module BUFH_X6M_A9TH(A, Y);
  input A;
  output Y;
  assign Y = A;
endmodule

module BUFH_X7P5M_A9TH(A, Y);
  input A;
  output Y;
  assign Y = A;
endmodule

module BUFH_X9M_A9TH(A, Y);
  input A;
  output Y;
  assign Y = A;
endmodule

module BUFX1(A, Y);
  input A;
  output Y;
  assign Y = A;
endmodule

module BUF_X0P7M_A9TH(A, Y);
  input A;
  output Y;
  assign Y = A;
endmodule

module BUF_X0P8M_A9TH(A, Y);
  input A;
  output Y;
  assign Y = A;
endmodule

module BUF_X11M_A9TH(A, Y);
  input A;
  output Y;
  assign Y = A;
endmodule

module BUF_X12(I, Z);
  input I;
  output Z;
  assign Z = I;
endmodule

module BUF_X16M_A9TH(A, Y);
  input A;
  output Y;
  assign Y = A;
endmodule

module BUF_X1M_A9TH(A, Y);
  input A;
  output Y;
  assign Y = A;
endmodule

module BUF_X2(I, Z);
  input I;
  output Z;
  assign Z = I;
endmodule

module BUF_X2M_A9TH(A, Y);
  input A;
  output Y;
  assign Y = A;
endmodule

module BUF_X3M_A9TH(A, Y);
  input A;
  output Y;
  assign Y = A;
endmodule

module BUF_X3P5M_A9TH(A, Y);
  input A;
  output Y;
  assign Y = A;
endmodule

module BUF_X4(I, Z);
  input I;
  output Z;
  assign Z = I;
endmodule

module BUF_X4M_A9TH(A, Y);
  input A;
  output Y;
  assign Y = A;
endmodule

module BUF_X5M_A9TH(A, Y);
  input A;
  output Y;
  assign Y = A;
endmodule

module BUF_X6M_A9TH(A, Y);
  input A;
  output Y;
  assign Y = A;
endmodule

module BUF_X7P5M_A9TH(A, Y);
  input A;
  output Y;
  assign Y = A;
endmodule

module BUF_X8(I, Z);
  input I;
  output Z;
  assign Z = I;
endmodule

module BUF_X9M_A9TH(A, Y);
  input A;
  output Y;
  assign Y = A;
endmodule

module CLKBUF_X1(I, Z);
  input I;
  output Z;
  assign Z = I;
endmodule

module CLKBUF_X12(I, Z);
  input I;
  output Z;
  assign Z = I;
endmodule

module CLKBUF_X2(I, Z);
  input I;
  output Z;
  assign Z = I;
endmodule

module CLKBUF_X4(I, Z);
  input I;
  output Z;
  assign Z = I;
endmodule

module CLKBUF_X8(I, Z);
  input I;
  output Z;
  assign Z = I;
endmodule

module DFFARX1(D, CLK, RSTB, Q, QN);
  input D, CLK, RSTB;
  output Q, QN;
  assign Q = D;
  assign QN = ~(D);
endmodule

module DFFNX2(CLK, D, Q);
  input CLK, D;
  output Q;
  assign Q = D;
endmodule

module DFFX2(CLK, D, Q);
  input CLK, D;
  output Q;
  assign Q = D;
endmodule

module DFFX2_N(CLK, D, QN);
  input CLK, D;
  output QN;
  assign QN = ~(D);
endmodule

module FA_X1(A, B, CI, CO, S);
  input A, B, CI;
  output CO, S;
  assign CO = ((A & B) | (A & CI) | (B & CI));
  assign S = (A ^ B ^ CI);
endmodule

module HADDX1(A0, B0, C1, SO);
  input A0, B0;
  output C1, SO;
  assign C1 = (A0 & B0);
  assign SO = (A0 ^ B0);
endmodule

module HA_X1(A, B, CO, S);
  input A, B;
  output CO, S;
  assign CO = (A & B);
  assign S = (A ^ B);
endmodule

module INVX0(IN, QN);
  input IN;
  output QN;
  assign QN = ~(IN);
endmodule

module INVX1_RS(A, Y);
  input A;
  output Y;
  assign Y = ~(A);
endmodule

module INVX8_S(IN, QN);
  input IN;
  output QN;
  assign QN = ~(IN);
endmodule

module INV_X0P5B_A9TH(A, Y);
  input A;
  output Y;
  assign Y = ~(A);
endmodule

module INV_X0P6M_A9TH(A, Y);
  input A;
  output Y;
  assign Y = ~(A);
endmodule

module INV_X0P7M_A9TH(A, Y);
  input A;
  output Y;
  assign Y = ~(A);
endmodule

module INV_X0P8M_A9TH(A, Y);
  input A;
  output Y;
  assign Y = ~(A);
endmodule

module INV_X1(I, ZN);
  input I;
  output ZN;
  assign ZN = ~(I);
endmodule

module INV_X11M_A9TH(A, Y);
  input A;
  output Y;
  assign Y = ~(A);
endmodule

module INV_X12(I, ZN);
  input I;
  output ZN;
  assign ZN = ~(I);
endmodule

module INV_X16M_A9TH(A, Y);
  input A;
  output Y;
  assign Y = ~(A);
endmodule

module INV_X1M_A9TH(A, Y);
  input A;
  output Y;
  assign Y = ~(A);
endmodule

module INV_X1P2M_A9TH(A, Y);
  input A;
  output Y;
  assign Y = ~(A);
endmodule

module INV_X1P4M_A9TH(A, Y);
  input A;
  output Y;
  assign Y = ~(A);
endmodule

module INV_X1P7M_A9TH(A, Y);
  input A;
  output Y;
  assign Y = ~(A);
endmodule

module INV_X2(I, ZN);
  input I;
  output ZN;
  assign ZN = ~(I);
endmodule

module INV_X2M_A9TH(A, Y);
  input A;
  output Y;
  assign Y = ~(A);
endmodule

module INV_X2P5M_A9TH(A, Y);
  input A;
  output Y;
  assign Y = ~(A);
endmodule

module INV_X3M_A9TH(A, Y);
  input A;
  output Y;
  assign Y = ~(A);
endmodule

module INV_X3P5M_A9TH(A, Y);
  input A;
  output Y;
  assign Y = ~(A);
endmodule

module INV_X4(I, ZN);
  input I;
  output ZN;
  assign ZN = ~(I);
endmodule

module INV_X4M_A9TH(A, Y);
  input A;
  output Y;
  assign Y = ~(A);
endmodule

module INV_X5M_A9TH(A, Y);
  input A;
  output Y;
  assign Y = ~(A);
endmodule

module INV_X6M_A9TH(A, Y);
  input A;
  output Y;
  assign Y = ~(A);
endmodule

module INV_X7P5M_A9TH(A, Y);
  input A;
  output Y;
  assign Y = ~(A);
endmodule

module INV_X8(I, ZN);
  input I;
  output ZN;
  assign ZN = ~(I);
endmodule

module INV_X9M_A9TH(A, Y);
  input A;
  output Y;
  assign Y = ~(A);
endmodule

module ISOLANDX1(D, ISO, Q);
  input D, ISO;
  output Q;
  assign Q = (D ^ ISO);
endmodule

module LSDNENX1(D, ENB, Q);
  input D, ENB;
  output Q;
  assign Q = (D ^ ENB);
endmodule

module LSDNX1(D, Q);
  input D;
  output Q;
  assign Q = D;
endmodule

module MUX21X1(IN1, IN2, S, Q);
  input IN1, IN2;
  output S, Q;
  assign S = (IN2 ? IN2 : IN1);
  assign Q = (IN2 ? IN2 : IN1);
endmodule

module MUX21X2(IN1, IN2, S, Q);
  input IN1, IN2;
  output S, Q;
  assign S = (IN2 ? IN2 : IN1);
  assign Q = (IN2 ? IN2 : IN1);
endmodule

module MUX2_X1(I0, I1, S, Z);
  input I0, I1;
  output S, Z;
  assign S = (I1 ? I1 : I0);
  assign Z = (I1 ? I1 : I0);
endmodule

module MX2X1_RS(A, B, S0, Y);
  input A, B, S0;
  output Y;
  assign Y = (A ^ B ^ S0);
endmodule

module MX2_X0P5M_A9TH(A, B, S0, Y);
  input A, B, S0;
  output Y;
  assign Y = (A ^ B ^ S0);
endmodule

module MX2_X0P7M_A9TH(A, B, S0, Y);
  input A, B, S0;
  output Y;
  assign Y = (A ^ B ^ S0);
endmodule

module MXT2_X0P5M_A9TH(A, B, S0, Y);
  input A, B, S0;
  output Y;
  assign Y = (A ^ B ^ S0);
endmodule

module NAND2B_X2M_A9TH(AN, B, Y);
  input AN, B;
  output Y;
  assign Y = ~((AN & B));
endmodule

module NAND2B_X4M_A9TH(AN, B, Y);
  input AN, B;
  output Y;
  assign Y = ~((AN & B));
endmodule

module NAND2B_X6M_A9TH(AN, B, Y);
  input AN, B;
  output Y;
  assign Y = ~((AN & B));
endmodule

module NAND2B_X8M_A9TH(AN, B, Y);
  input AN, B;
  output Y;
  assign Y = ~((AN & B));
endmodule

module NAND2X0(IN1, IN2, QN);
  input IN1, IN2;
  output QN;
  assign QN = ~((IN1 & IN2));
endmodule

module NAND2X1(IN1, IN2, QN);
  input IN1, IN2;
  output QN;
  assign QN = ~((IN1 & IN2));
endmodule

module NAND2X1_RS(A, B, Y);
  input A, B;
  output Y;
  assign Y = ~((A & B));
endmodule

module NAND2XB_X0P5M_A9TH(BN, A, Y);
  input BN, A;
  output Y;
  assign Y = ~((BN & A));
endmodule

module NAND2XB_X0P7M_A9TH(BN, A, Y);
  input BN, A;
  output Y;
  assign Y = ~((BN & A));
endmodule

module NAND2XB_X1M_A9TH(BN, A, Y);
  input BN, A;
  output Y;
  assign Y = ~((BN & A));
endmodule

module NAND2XB_X1P4M_A9TH(BN, A, Y);
  input BN, A;
  output Y;
  assign Y = ~((BN & A));
endmodule

module NAND2XB_X2M_A9TH(BN, A, Y);
  input BN, A;
  output Y;
  assign Y = ~((BN & A));
endmodule

module NAND2XB_X3M_A9TH(BN, A, Y);
  input BN, A;
  output Y;
  assign Y = ~((BN & A));
endmodule

module NAND2_X0P5M_A9TH(A, B, Y);
  input A, B;
  output Y;
  assign Y = ~((A & B));
endmodule

module NAND2_X0P7A_A9TH(A, B, Y);
  input A, B;
  output Y;
  assign Y = ~((A & B));
endmodule

module NAND2_X0P7M_A9TH(A, B, Y);
  input A, B;
  output Y;
  assign Y = ~((A & B));
endmodule

module NAND2_X1(A1, A2, ZN);
  input A1, A2;
  output ZN;
  assign ZN = ~((A1 & A2));
endmodule

module NAND2_X1A_A9TH(A, B, Y);
  input A, B;
  output Y;
  assign Y = ~((A & B));
endmodule

module NAND2_X1M_A9TH(A, B, Y);
  input A, B;
  output Y;
  assign Y = ~((A & B));
endmodule

module NAND2_X1P4M_A9TH(A, B, Y);
  input A, B;
  output Y;
  assign Y = ~((A & B));
endmodule

module NAND2_X2(A1, A2, ZN);
  input A1, A2;
  output ZN;
  assign ZN = ~((A1 & A2));
endmodule

module NAND2_X2A_A9TH(A, B, Y);
  input A, B;
  output Y;
  assign Y = ~((A & B));
endmodule

module NAND2_X2M_A9TH(A, B, Y);
  input A, B;
  output Y;
  assign Y = ~((A & B));
endmodule

module NAND2_X3A_A9TH(A, B, Y);
  input A, B;
  output Y;
  assign Y = ~((A & B));
endmodule

module NAND2_X3M_A9TH(A, B, Y);
  input A, B;
  output Y;
  assign Y = ~((A & B));
endmodule

module NAND2_X4A_A9TH(A, B, Y);
  input A, B;
  output Y;
  assign Y = ~((A & B));
endmodule

module NAND2_X4M_A9TH(A, B, Y);
  input A, B;
  output Y;
  assign Y = ~((A & B));
endmodule

module NAND2_X6M_A9TH(A, B, Y);
  input A, B;
  output Y;
  assign Y = ~((A & B));
endmodule

module NAND2_X8A_A9TH(A, B, Y);
  input A, B;
  output Y;
  assign Y = ~((A & B));
endmodule

module NAND2_X8M_A9TH(A, B, Y);
  input A, B;
  output Y;
  assign Y = ~((A & B));
endmodule

module NAND3B_X0P5M_A9TH(AN, B, C, Y);
  input AN, B, C;
  output Y;
  assign Y = ~((AN & B & C));
endmodule

module NAND3B_X0P7M_A9TH(AN, B, C, Y);
  input AN, B, C;
  output Y;
  assign Y = ~((AN & B & C));
endmodule

module NAND3B_X1M_A9TH(AN, B, C, Y);
  input AN, B, C;
  output Y;
  assign Y = ~((AN & B & C));
endmodule

module NAND3X0(IN1, IN2, IN3, QN);
  input IN1, IN2, IN3;
  output QN;
  assign QN = ~((IN1 & IN2 & IN3));
endmodule

module NAND3X1(IN1, IN2, IN3, QN);
  input IN1, IN2, IN3;
  output QN;
  assign QN = ~((IN1 & IN2 & IN3));
endmodule

module NAND3X1_RS(A, B, C, Y);
  input A, B, C;
  output Y;
  assign Y = ~((A & B & C));
endmodule

module NAND3X4(IN1, IN2, IN3, QN);
  input IN1, IN2, IN3;
  output QN;
  assign QN = ~((IN1 & IN2 & IN3));
endmodule

module NAND3_X0P5A_A9TH(A, B, C, Y);
  input A, B, C;
  output Y;
  assign Y = ~((A & B & C));
endmodule

module NAND3_X0P7M_A9TH(A, B, C, Y);
  input A, B, C;
  output Y;
  assign Y = ~((A & B & C));
endmodule

module NAND3_X1(A1, A2, A3, ZN);
  input A1, A2, A3;
  output ZN;
  assign ZN = ~((A1 & A2 & A3));
endmodule

module NAND3_X1M_A9TH(A, B, C, Y);
  input A, B, C;
  output Y;
  assign Y = ~((A & B & C));
endmodule

module NAND3_X2(A1, A2, A3, ZN);
  input A1, A2, A3;
  output ZN;
  assign ZN = ~((A1 & A2 & A3));
endmodule

module NAND3_X2A_A9TH(A, B, C, Y);
  input A, B, C;
  output Y;
  assign Y = ~((A & B & C));
endmodule

module NAND3_X2M_A9TH(A, B, C, Y);
  input A, B, C;
  output Y;
  assign Y = ~((A & B & C));
endmodule

module NAND3_X3A_A9TH(A, B, C, Y);
  input A, B, C;
  output Y;
  assign Y = ~((A & B & C));
endmodule

module NAND3_X3M_A9TH(A, B, C, Y);
  input A, B, C;
  output Y;
  assign Y = ~((A & B & C));
endmodule

module NAND4X0(IN1, IN2, IN3, IN4, QN);
  input IN1, IN2, IN3, IN4;
  output QN;
  assign QN = ~((IN1 & IN2 & IN3 & IN4));
endmodule

module NAND4X1(IN1, IN2, IN3, IN4, QN);
  input IN1, IN2, IN3, IN4;
  output QN;
  assign QN = ~((IN1 & IN2 & IN3 & IN4));
endmodule

module NAND4X1_RS(A, B, C, D, Y);
  input A, B, C, D;
  output Y;
  assign Y = ~((A & B & C & D));
endmodule

module NAND4_X1(A1, A2, A3, A4, ZN);
  input A1, A2, A3, A4;
  output ZN;
  assign ZN = ~((A1 & A2 & A3 & A4));
endmodule

module NAND4_X1A_A9TH(A, B, C, D, Y);
  input A, B, C, D;
  output Y;
  assign Y = ~((A & B & C & D));
endmodule

module NBUFFX2(IN, Q);
  input IN;
  output Q;
  assign Q = IN;
endmodule

module NOR2B_X1M_A9TH(AN, B, Y);
  input AN, B;
  output Y;
  assign Y = ~((AN | B));
endmodule

module NOR2B_X6M_A9TH(AN, B, Y);
  input AN, B;
  output Y;
  assign Y = ~((AN | B));
endmodule

module NOR2X0(IN1, IN2, QN);
  input IN1, IN2;
  output QN;
  assign QN = ~((IN1 | IN2));
endmodule

module NOR2X1_RS(A, B, Y);
  input A, B;
  output Y;
  assign Y = ~((A | B));
endmodule

module NOR2X2(IN1, IN2, QN);
  input IN1, IN2;
  output QN;
  assign QN = ~((IN1 | IN2));
endmodule

module NOR2XB_X0P7M_A9TH(BN, A, Y);
  input BN, A;
  output Y;
  assign Y = ~((BN | A));
endmodule

module NOR2XB_X1M_A9TH(BN, A, Y);
  input BN, A;
  output Y;
  assign Y = ~((BN | A));
endmodule

module NOR2XB_X1P4M_A9TH(BN, A, Y);
  input BN, A;
  output Y;
  assign Y = ~((BN | A));
endmodule

module NOR2XB_X2M_A9TH(BN, A, Y);
  input BN, A;
  output Y;
  assign Y = ~((BN | A));
endmodule

module NOR2XB_X6M_A9TH(BN, A, Y);
  input BN, A;
  output Y;
  assign Y = ~((BN | A));
endmodule

module NOR2_X0P5M_A9TH(A, B, Y);
  input A, B;
  output Y;
  assign Y = ~((A | B));
endmodule

module NOR2_X0P7A_A9TH(A, B, Y);
  input A, B;
  output Y;
  assign Y = ~((A | B));
endmodule

module NOR2_X1(A1, A2, ZN);
  input A1, A2;
  output ZN;
  assign ZN = ~((A1 | A2));
endmodule

module NOR2_X1A_A9TH(A, B, Y);
  input A, B;
  output Y;
  assign Y = ~((A | B));
endmodule

module NOR2_X1P4A_A9TH(A, B, Y);
  input A, B;
  output Y;
  assign Y = ~((A | B));
endmodule

module NOR2_X2(A1, A2, ZN);
  input A1, A2;
  output ZN;
  assign ZN = ~((A1 | A2));
endmodule

module NOR2_X2A_A9TH(A, B, Y);
  input A, B;
  output Y;
  assign Y = ~((A | B));
endmodule

module NOR2_X3M_A9TH(A, B, Y);
  input A, B;
  output Y;
  assign Y = ~((A | B));
endmodule

module NOR2_X4M_A9TH(A, B, Y);
  input A, B;
  output Y;
  assign Y = ~((A | B));
endmodule

module NOR2_X6M_A9TH(A, B, Y);
  input A, B;
  output Y;
  assign Y = ~((A | B));
endmodule

module NOR2_X8M_A9TH(A, B, Y);
  input A, B;
  output Y;
  assign Y = ~((A | B));
endmodule

module NOR3X0(IN1, IN2, IN3, QN);
  input IN1, IN2, IN3;
  output QN;
  assign QN = ~((IN1 | IN2 | IN3));
endmodule

module NOR3_X0P5A_A9TH(A, B, C, Y);
  input A, B, C;
  output Y;
  assign Y = ~((A | B | C));
endmodule

module NOR3_X1(A1, A2, A3, ZN);
  input A1, A2, A3;
  output ZN;
  assign ZN = ~((A1 | A2 | A3));
endmodule

module NOR3_X1A_A9TH(A, B, C, Y);
  input A, B, C;
  output Y;
  assign Y = ~((A | B | C));
endmodule

module NOR3_X2(A1, A2, A3, ZN);
  input A1, A2, A3;
  output ZN;
  assign ZN = ~((A1 | A2 | A3));
endmodule

module NOR4X0(IN1, IN2, IN3, IN4, QN);
  input IN1, IN2, IN3, IN4;
  output QN;
  assign QN = ~((IN1 | IN2 | IN3 | IN4));
endmodule

module NOR4X1(IN1, IN2, IN3, IN4, QN);
  input IN1, IN2, IN3, IN4;
  output QN;
  assign QN = ~((IN1 | IN2 | IN3 | IN4));
endmodule

module NOR4_X1(A1, A2, A3, A4, ZN);
  input A1, A2, A3, A4;
  output ZN;
  assign ZN = ~((A1 | A2 | A3 | A4));
endmodule

module NORI3X1(IN1, IN2, IN3, QN);
  input IN1, IN2, IN3;
  output QN;
  assign QN = ~((IN1 | IN2 | IN3));
endmodule

module OA21X1(IN1, IN2, IN3, Q);
  input IN1, IN2, IN3;
  output Q;
  assign Q = (IN1 | IN2 | IN3);
endmodule

module OA21_X0P5M_A9TH(A0, A1, B0, Y);
  input A0, A1, B0;
  output Y;
  assign Y = (A0 | A1 | B0);
endmodule

module OA21_X0P7M_A9TH(A0, A1, B0, Y);
  input A0, A1, B0;
  output Y;
  assign Y = (A0 | A1 | B0);
endmodule

module OA21_X1M_A9TH(A0, A1, B0, Y);
  input A0, A1, B0;
  output Y;
  assign Y = (A0 | A1 | B0);
endmodule

module OA21_X8M_A9TH(A0, A1, B0, Y);
  input A0, A1, B0;
  output Y;
  assign Y = (A0 | A1 | B0);
endmodule

module OA221X1(IN1, IN2, IN3, IN4, IN5, Q);
  input IN1, IN2, IN3, IN4, IN5;
  output Q;
  assign Q = (IN1 | IN2 | IN3 | IN4 | IN5);
endmodule

module OA222X1(IN1, IN2, IN3, IN4, IN5, IN6, Q);
  input IN1, IN2, IN3, IN4, IN5, IN6;
  output Q;
  assign Q = (IN1 | IN2 | IN3 | IN4 | IN5 | IN6);
endmodule

module OA22X1(IN1, IN2, IN3, IN4, Q);
  input IN1, IN2, IN3, IN4;
  output Q;
  assign Q = (IN1 | IN2 | IN3 | IN4);
endmodule

module OA22X1_S38584(IN1, IN2, IN3, IN4, Q);
  input IN1, IN2, IN3, IN4;
  output Q;
  assign Q = (IN1 | IN2 | IN3 | IN4);
endmodule

module OA22_X0P5M_A9TH(A0, A1, B0, B1, Y);
  input A0, A1, B0, B1;
  output Y;
  assign Y = (A0 | A1 | B0 | B1);
endmodule

module OA22_X0P7M_A9TH(A0, A1, B0, B1, Y);
  input A0, A1, B0, B1;
  output Y;
  assign Y = (A0 | A1 | B0 | B1);
endmodule

module OA22_X1M_A9TH(A0, A1, B0, B1, Y);
  input A0, A1, B0, B1;
  output Y;
  assign Y = (A0 | A1 | B0 | B1);
endmodule

module OAI211_X0P7M_A9TH(A0, A1, B0, C0, Y);
  input A0, A1, B0, C0;
  output Y;
  assign Y = ~((A0 | A1 | B0 | C0));
endmodule

module OAI211_X1M_A9TH(A0, A1, B0, C0, Y);
  input A0, A1, B0, C0;
  output Y;
  assign Y = ~((A0 | A1 | B0 | C0));
endmodule

module OAI211_X1P4M_A9TH(A0, A1, B0, C0, Y);
  input A0, A1, B0, C0;
  output Y;
  assign Y = ~((A0 | A1 | B0 | C0));
endmodule

module OAI211_X2M_A9TH(A0, A1, B0, C0, Y);
  input A0, A1, B0, C0;
  output Y;
  assign Y = ~((A0 | A1 | B0 | C0));
endmodule

module OAI211_X3M_A9TH(A0, A1, B0, C0, Y);
  input A0, A1, B0, C0;
  output Y;
  assign Y = ~((A0 | A1 | B0 | C0));
endmodule

module OAI211_X4M_A9TH(A0, A1, B0, C0, Y);
  input A0, A1, B0, C0;
  output Y;
  assign Y = ~((A0 | A1 | B0 | C0));
endmodule

module OAI21B_X0P5M_A9TH(A0, A1, B0N, Y);
  input A0, A1, B0N;
  output Y;
  assign Y = ~((A0 | A1 | B0N));
endmodule

module OAI21B_X0P7M_A9TH(A0, A1, B0N, Y);
  input A0, A1, B0N;
  output Y;
  assign Y = ~((A0 | A1 | B0N));
endmodule

module OAI21B_X1M_A9TH(A0, A1, B0N, Y);
  input A0, A1, B0N;
  output Y;
  assign Y = ~((A0 | A1 | B0N));
endmodule

module OAI21B_X1P4M_A9TH(A0, A1, B0N, Y);
  input A0, A1, B0N;
  output Y;
  assign Y = ~((A0 | A1 | B0N));
endmodule

module OAI21B_X2M_A9TH(A0, A1, B0N, Y);
  input A0, A1, B0N;
  output Y;
  assign Y = ~((A0 | A1 | B0N));
endmodule

module OAI21X1(IN1, IN2, IN3, QN);
  input IN1, IN2, IN3;
  output QN;
  assign QN = ~((IN1 | IN2 | IN3));
endmodule

module OAI21X1_RS(A0, A1, B0, Y);
  input A0, A1, B0;
  output Y;
  assign Y = ~((A0 | A1 | B0));
endmodule

module OAI21_X0P5M_A9TH(A0, A1, B0, Y);
  input A0, A1, B0;
  output Y;
  assign Y = ~((A0 | A1 | B0));
endmodule

module OAI21_X0P7M_A9TH(A0, A1, B0, Y);
  input A0, A1, B0;
  output Y;
  assign Y = ~((A0 | A1 | B0));
endmodule

module OAI21_X1(A1, A2, B, ZN);
  input A1, A2, B;
  output ZN;
  assign ZN = ~((A1 | A2 | B));
endmodule

module OAI21_X1M_A9TH(A0, A1, B0, Y);
  input A0, A1, B0;
  output Y;
  assign Y = ~((A0 | A1 | B0));
endmodule

module OAI21_X1P4M_A9TH(A0, A1, B0, Y);
  input A0, A1, B0;
  output Y;
  assign Y = ~((A0 | A1 | B0));
endmodule

module OAI21_X2(A1, A2, B, ZN);
  input A1, A2, B;
  output ZN;
  assign ZN = ~((A1 | A2 | B));
endmodule

module OAI21_X2M_A9TH(A0, A1, B0, Y);
  input A0, A1, B0;
  output Y;
  assign Y = ~((A0 | A1 | B0));
endmodule

module OAI21_X3M_A9TH(A0, A1, B0, Y);
  input A0, A1, B0;
  output Y;
  assign Y = ~((A0 | A1 | B0));
endmodule

module OAI21_X4M_A9TH(A0, A1, B0, Y);
  input A0, A1, B0;
  output Y;
  assign Y = ~((A0 | A1 | B0));
endmodule

module OAI21_X6M_A9TH(A0, A1, B0, Y);
  input A0, A1, B0;
  output Y;
  assign Y = ~((A0 | A1 | B0));
endmodule

module OAI21_X8M_A9TH(A0, A1, B0, Y);
  input A0, A1, B0;
  output Y;
  assign Y = ~((A0 | A1 | B0));
endmodule

module OAI221X1(IN1, IN2, IN3, IN4, IN5, QN);
  input IN1, IN2, IN3, IN4, IN5;
  output QN;
  assign QN = ~((IN1 | IN2 | IN3 | IN4 | IN5));
endmodule

module OAI221_X0P5M_A9TH(A0, A1, B0, B1, C0, Y);
  input A0, A1, B0, B1, C0;
  output Y;
  assign Y = ~((A0 | A1 | B0 | B1 | C0));
endmodule

module OAI221_X0P7M_A9TH(A0, A1, B0, B1, C0, Y);
  input A0, A1, B0, B1, C0;
  output Y;
  assign Y = ~((A0 | A1 | B0 | B1 | C0));
endmodule

module OAI222X1(IN1, IN2, IN3, IN4, IN5, IN6, QN);
  input IN1, IN2, IN3, IN4, IN5, IN6;
  output QN;
  assign QN = ~((IN1 | IN2 | IN3 | IN4 | IN5 | IN6));
endmodule

module OAI22X1(IN1, IN2, IN3, IN4, QN);
  input IN1, IN2, IN3, IN4;
  output QN;
  assign QN = ~((IN1 | IN2 | IN3 | IN4));
endmodule

module OAI22_X0P5M_A9TH(A0, A1, B0, B1, Y);
  input A0, A1, B0, B1;
  output Y;
  assign Y = ~((A0 | A1 | B0 | B1));
endmodule

module OAI22_X0P7M_A9TH(A0, A1, B0, B1, Y);
  input A0, A1, B0, B1;
  output Y;
  assign Y = ~((A0 | A1 | B0 | B1));
endmodule

module OAI22_X1(A1, A2, B1, B2, ZN);
  input A1, A2, B1, B2;
  output ZN;
  assign ZN = ~((A1 | A2 | B1 | B2));
endmodule

module OAI22_X1M_A9TH(A0, A1, B0, B1, Y);
  input A0, A1, B0, B1;
  output Y;
  assign Y = ~((A0 | A1 | B0 | B1));
endmodule

module OAI22_X1P4M_A9TH(A0, A1, B0, B1, Y);
  input A0, A1, B0, B1;
  output Y;
  assign Y = ~((A0 | A1 | B0 | B1));
endmodule

module OAI22_X2(A1, A2, B1, B2, ZN);
  input A1, A2, B1, B2;
  output ZN;
  assign ZN = ~((A1 | A2 | B1 | B2));
endmodule

module OAI22_X2M_A9TH(A0, A1, B0, B1, Y);
  input A0, A1, B0, B1;
  output Y;
  assign Y = ~((A0 | A1 | B0 | B1));
endmodule

module OAI22_X3M_A9TH(A0, A1, B0, B1, Y);
  input A0, A1, B0, B1;
  output Y;
  assign Y = ~((A0 | A1 | B0 | B1));
endmodule

module OAI2XB1_X0P5M_A9TH(A1N, A0, B0, Y);
  input A1N, A0, B0;
  output Y;
  assign Y = ~((A1N | A0 | B0));
endmodule

module OAI2XB1_X0P7M_A9TH(A1N, A0, B0, Y);
  input A1N, A0, B0;
  output Y;
  assign Y = ~((A1N | A0 | B0));
endmodule

module OAI2XB1_X1M_A9TH(A1N, A0, B0, Y);
  input A1N, A0, B0;
  output Y;
  assign Y = ~((A1N | A0 | B0));
endmodule

module OAI2XB1_X1P4M_A9TH(A1N, A0, B0, Y);
  input A1N, A0, B0;
  output Y;
  assign Y = ~((A1N | A0 | B0));
endmodule

module OAI2XB1_X2M_A9TH(A1N, A0, B0, Y);
  input A1N, A0, B0;
  output Y;
  assign Y = ~((A1N | A0 | B0));
endmodule

module OAI2XB1_X3M_A9TH(A1N, A0, B0, Y);
  input A1N, A0, B0;
  output Y;
  assign Y = ~((A1N | A0 | B0));
endmodule

module OAI2XB1_X4M_A9TH(A1N, A0, B0, Y);
  input A1N, A0, B0;
  output Y;
  assign Y = ~((A1N | A0 | B0));
endmodule

module OR2X1(IN1, IN2, Q);
  input IN1, IN2;
  output Q;
  assign Q = (IN1 | IN2);
endmodule

module OR2X1_RS(A, B, Y);
  input A, B;
  output Y;
  assign Y = (A | B);
endmodule

module OR2_X0P5M_A9TH(A, B, Y);
  input A, B;
  output Y;
  assign Y = (A | B);
endmodule

module OR2_X1(A1, A2, Z);
  input A1, A2;
  output Z;
  assign Z = (A1 | A2);
endmodule

module OR2_X1M_A9TH(A, B, Y);
  input A, B;
  output Y;
  assign Y = (A | B);
endmodule

module OR2_X1P4M_A9TH(A, B, Y);
  input A, B;
  output Y;
  assign Y = (A | B);
endmodule

module OR2_X2(A1, A2, Z);
  input A1, A2;
  output Z;
  assign Z = (A1 | A2);
endmodule

module OR2_X2M_A9TH(A, B, Y);
  input A, B;
  output Y;
  assign Y = (A | B);
endmodule

module OR2_X3M_A9TH(A, B, Y);
  input A, B;
  output Y;
  assign Y = (A | B);
endmodule

module OR2_X4M_A9TH(A, B, Y);
  input A, B;
  output Y;
  assign Y = (A | B);
endmodule

module OR2_X6M_A9TH(A, B, Y);
  input A, B;
  output Y;
  assign Y = (A | B);
endmodule

module OR2_X8M_A9TH(A, B, Y);
  input A, B;
  output Y;
  assign Y = (A | B);
endmodule

module OR3X1(IN1, IN2, IN3, Q);
  input IN1, IN2, IN3;
  output Q;
  assign Q = (IN1 | IN2 | IN3);
endmodule

module OR3_X0P5M_A9TH(A, B, C, Y);
  input A, B, C;
  output Y;
  assign Y = (A | B | C);
endmodule

module OR4X1(IN1, IN2, IN3, IN4, Q);
  input IN1, IN2, IN3, IN4;
  output Q;
  assign Q = (IN1 | IN2 | IN3 | IN4);
endmodule

module OR4X1_RS(A, B, C, D, Y);
  input A, B, C, D;
  output Y;
  assign Y = (A | B | C | D);
endmodule

module SDFFSRX1(D, SI, SE, CK, SN, RN, Q);
  input D, SI, SE, CK, SN, RN;
  output Q;
  assign Q = D;
endmodule

module SDFFSRX1_RS(D, SI, SE, CK, SN, RN, Q, QN);
  input D, SI, SE, CK, SN, RN;
  output Q, QN;
  assign Q = D;
  assign QN = ~(D);
endmodule

module SDFFX1(D, SI, SE, CLK, Q, QN);
  input D, SI, SE, CLK;
  output Q, QN;
  assign Q = D;
  assign QN = ~(D);
endmodule

module XNOR2X1(IN1, IN2, Q);
  input IN1, IN2;
  output Q;
  assign Q = ~((IN1 ^ IN2));
endmodule

module XNOR2_X0P5M_A9TH(A, B, Y);
  input A, B;
  output Y;
  assign Y = ~((A ^ B));
endmodule

module XNOR2_X0P7M_A9TH(A, B, Y);
  input A, B;
  output Y;
  assign Y = ~((A ^ B));
endmodule

module XNOR2_X1(A1, A2, ZN);
  input A1, A2;
  output ZN;
  assign ZN = ~((A1 ^ A2));
endmodule

module XNOR2_X1M_A9TH(A, B, Y);
  input A, B;
  output Y;
  assign Y = ~((A ^ B));
endmodule

module XNOR2_X2M_A9TH(A, B, Y);
  input A, B;
  output Y;
  assign Y = ~((A ^ B));
endmodule

module XNOR2_X3M_A9TH(A, B, Y);
  input A, B;
  output Y;
  assign Y = ~((A ^ B));
endmodule

module XNOR2_X4M_A9TH(A, B, Y);
  input A, B;
  output Y;
  assign Y = ~((A ^ B));
endmodule

module XNOR3X1(IN1, IN2, IN3, Q);
  input IN1, IN2, IN3;
  output Q;
  assign Q = ~((IN1 ^ IN2 ^ IN3));
endmodule

module XNOR3_X0P5M_A9TH(A, B, C, Y);
  input A, B, C;
  output Y;
  assign Y = ~((A ^ B ^ C));
endmodule

module XOR2X1(IN1, IN2, Q);
  input IN1, IN2;
  output Q;
  assign Q = (IN1 ^ IN2);
endmodule

module XOR2X1_RS(A, B, Y);
  input A, B;
  output Y;
  assign Y = (A ^ B);
endmodule

module XOR2_X0P5M_A9TH(A, B, Y);
  input A, B;
  output Y;
  assign Y = (A ^ B);
endmodule

module XOR2_X0P7M_A9TH(A, B, Y);
  input A, B;
  output Y;
  assign Y = (A ^ B);
endmodule

module XOR2_X1(A1, A2, Z);
  input A1, A2;
  output Z;
  assign Z = (A1 ^ A2);
endmodule

module XOR2_X1M_A9TH(A, B, Y);
  input A, B;
  output Y;
  assign Y = (A ^ B);
endmodule

module XOR2_X2M_A9TH(A, B, Y);
  input A, B;
  output Y;
  assign Y = (A ^ B);
endmodule

module XOR2_X3M_A9TH(A, B, Y);
  input A, B;
  output Y;
  assign Y = (A ^ B);
endmodule

module XOR2_X4M_A9TH(A, B, Y);
  input A, B;
  output Y;
  assign Y = (A ^ B);
endmodule

module XOR3X1(IN1, IN2, IN3, Q);
  input IN1, IN2, IN3;
  output Q;
  assign Q = (IN1 ^ IN2 ^ IN3);
endmodule

module XOR3_X0P5M_A9TH(A, B, C, Y);
  input A, B, C;
  output Y;
  assign Y = (A ^ B ^ C);
endmodule

module XOR3_X1M_A9TH(A, B, C, Y);
  input A, B, C;
  output Y;
  assign Y = (A ^ B ^ C);
endmodule

module XOR3_X2M_A9TH(A, B, C, Y);
  input A, B, C;
  output Y;
  assign Y = (A ^ B ^ C);
endmodule

module XOR3_X3M_A9TH(A, B, C, Y);
  input A, B, C;
  output Y;
  assign Y = (A ^ B ^ C);
endmodule

