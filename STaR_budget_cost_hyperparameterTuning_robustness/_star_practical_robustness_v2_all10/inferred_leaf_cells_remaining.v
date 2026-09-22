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

module AOI21_X0P7M_A9TH(A0, A1, B0, Y);
  input A0, A1, B0;
  output Y;
  assign Y = ~((A0 & A1 & B0));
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

module AOI221_X1M_A9TH(A0, A1, B0, B1, C0, Y);
  input A0, A1, B0, B1, C0;
  output Y;
  assign Y = ~((A0 & A1 & B0 & B1 & C0));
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

module AOI22_X1M_A9TH(A0, A1, B0, B1, Y);
  input A0, A1, B0, B1;
  output Y;
  assign Y = ~((A0 & A1 & B0 & B1));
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

module BUF_X9M_A9TH(A, Y);
  input A;
  output Y;
  assign Y = A;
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

module INV_X11M_A9TH(A, Y);
  input A;
  output Y;
  assign Y = ~(A);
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

module INV_X9M_A9TH(A, Y);
  input A;
  output Y;
  assign Y = ~(A);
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

module NAND3_X1M_A9TH(A, B, C, Y);
  input A, B, C;
  output Y;
  assign Y = ~((A & B & C));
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

module NAND4_X1A_A9TH(A, B, C, D, Y);
  input A, B, C, D;
  output Y;
  assign Y = ~((A & B & C & D));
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

module NOR3_X0P5A_A9TH(A, B, C, Y);
  input A, B, C;
  output Y;
  assign Y = ~((A | B | C));
endmodule

module NOR3_X1A_A9TH(A, B, C, Y);
  input A, B, C;
  output Y;
  assign Y = ~((A | B | C));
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

module OR2_X0P5M_A9TH(A, B, Y);
  input A, B;
  output Y;
  assign Y = (A | B);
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

module OR3_X0P5M_A9TH(A, B, C, Y);
  input A, B, C;
  output Y;
  assign Y = (A | B | C);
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

module XNOR3_X0P5M_A9TH(A, B, C, Y);
  input A, B, C;
  output Y;
  assign Y = ~((A ^ B ^ C));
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

