//Copyright 1986-2019 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2019.1 (win64) Build 2552052 Fri May 24 14:49:42 MDT 2019
//Date        : Tue Nov 10 01:23:25 2026
//Host        : JIM-LENOVO running 64-bit major release  (build 9200)
//Command     : generate_target design_or_and.bd
//Design      : design_or_and
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CORE_GENERATION_INFO = "design_or_and,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=design_or_and,x_ipVersion=1.00.a,x_ipLanguage=VERILOG,numBlks=23,numReposBlks=23,numNonXlnxBlks=0,numHierBlks=0,maxHierDepth=0,numSysgenBlks=0,numHlsBlks=0,numHdlrefBlks=0,numPkgbdBlks=0,bdsource=USER,synth_mode=OOC_per_IP}" *) (* HW_HANDOFF = "design_or_and.hwdef" *) 
module design_or_and
   (sw0,
    sw1,
    sw2,
    sw3,
    y_0,
    y_1,
    y_2,
    y_3,
    y_4,
    y_5,
    y_6);
  input sw0;
  input sw1;
  input sw2;
  input sw3;
  output y_0;
  output y_1;
  output y_2;
  output y_3;
  output y_4;
  output y_5;
  output y_6;

  wire a_0_1;
  wire a_0_2;
  wire a_0_3;
  wire a_1_1;
  wire xup_and2_0_y;
  wire xup_and2_1_y;
  wire xup_and2_2_y;
  wire xup_and2_3_y;
  wire xup_and3_0_y;
  wire xup_and3_1_y;
  wire xup_inv_1_y;
  wire xup_inv_2_y;
  wire xup_inv_3_y;
  wire xup_or2_0_y;
  wire xup_or2_1_y;
  wire xup_or2_2_y;
  wire xup_or3_0_y;
  wire xup_or3_1_y;
  wire xup_or3_2_y;
  wire xup_or3_3_y;
  wire xup_or3_4_y;
  wire xup_or3_5_y;
  wire xup_or3_6_y;
  wire xup_or3_7_y;
  wire xup_or4_0_y;
  wire xup_or4_1_y;

  assign a_0_1 = sw0;
  assign a_0_2 = sw1;
  assign a_0_3 = sw2;
  assign a_1_1 = sw3;
  assign y_0 = xup_and2_0_y;
  assign y_1 = xup_and2_1_y;
  assign y_2 = xup_or3_3_y;
  assign y_3 = xup_and3_0_y;
  assign y_4 = xup_and2_2_y;
  assign y_5 = xup_and3_1_y;
  assign y_6 = xup_and2_3_y;
  design_or_and_xup_and2_0_0 xup_and2_0
       (.a(xup_or4_0_y),
        .b(xup_or3_0_y),
        .y(xup_and2_0_y));
  design_or_and_xup_and2_0_1 xup_and2_1
       (.a(xup_or3_1_y),
        .b(xup_or3_2_y),
        .y(xup_and2_1_y));
  design_or_and_xup_and2_1_0 xup_and2_2
       (.a(xup_inv_3_y),
        .b(xup_or2_0_y),
        .y(xup_and2_2_y));
  design_or_and_xup_and2_2_0 xup_and2_3
       (.a(xup_or3_5_y),
        .b(xup_or3_7_y),
        .y(xup_and2_3_y));
  design_or_and_xup_and3_0_0 xup_and3_0
       (.a(xup_or4_1_y),
        .b(xup_or3_4_y),
        .c(xup_or3_5_y),
        .y(xup_and3_0_y));
  design_or_and_xup_and3_0_1 xup_and3_1
       (.a(xup_or3_6_y),
        .b(xup_or2_1_y),
        .c(xup_or2_2_y),
        .y(xup_and3_1_y));
  design_or_and_xup_inv_0_0 xup_inv_0
       (.a(a_0_1));
  design_or_and_xup_inv_1_0 xup_inv_1
       (.a(a_0_2),
        .y(xup_inv_1_y));
  design_or_and_xup_inv_2_0 xup_inv_2
       (.a(a_0_3),
        .y(xup_inv_2_y));
  design_or_and_xup_inv_2_1 xup_inv_3
       (.a(a_1_1),
        .y(xup_inv_3_y));
  design_or_and_xup_or2_0_1 xup_or2_0
       (.a(xup_inv_1_y),
        .b(a_0_3),
        .y(xup_or2_0_y));
  design_or_and_xup_or2_1_0 xup_or2_1
       (.a(a_0_2),
        .b(xup_inv_2_y),
        .c(a_0_1),
        .y(xup_or2_1_y));
  design_or_and_xup_or2_2_0 xup_or2_2
       (.a(xup_inv_2_y),
        .b(xup_inv_3_y),
        .c(a_0_1),
        .y(xup_or2_2_y));
  design_or_and_xup_or3_0_1 xup_or3_0
       (.a(xup_inv_1_y),
        .b(a_0_3),
        .c(a_1_1),
        .d(a_0_1),
        .y(xup_or3_0_y));
  design_or_and_xup_or3_1_0 xup_or3_1
       (.a(a_1_1),
        .b(xup_inv_1_y),
        .c(xup_inv_2_y),
        .y(xup_or3_1_y));
  design_or_and_xup_or3_1_1 xup_or3_2
       (.a(a_0_3),
        .b(xup_inv_1_y),
        .c(xup_inv_3_y),
        .y(xup_or3_2_y));
  design_or_and_xup_or3_2_0 xup_or3_3
       (.a(a_0_2),
        .b(xup_inv_2_y),
        .c(a_1_1),
        .y(xup_or3_3_y));
  design_or_and_xup_or3_4_1 xup_or3_4
       (.a(xup_inv_1_y),
        .b(a_0_3),
        .c(a_1_1),
        .d(a_0_1),
        .y(xup_or3_4_y));
  design_or_and_xup_or3_5_1 xup_or3_5
       (.a(xup_inv_1_y),
        .b(xup_inv_2_y),
        .c(xup_inv_3_y),
        .d(a_0_1),
        .y(xup_or3_5_y));
  design_or_and_xup_or3_5_0 xup_or3_6
       (.a(a_0_1),
        .b(a_0_2),
        .c(xup_inv_3_y),
        .y(xup_or3_6_y));
  design_or_and_xup_or3_6_0 xup_or3_7
       (.a(a_0_1),
        .b(a_0_2),
        .c(a_0_3),
        .y(xup_or3_7_y));
  design_or_and_xup_or4_0_0 xup_or4_0
       (.a(a_0_1),
        .b(a_0_2),
        .c(a_0_3),
        .d(xup_inv_3_y),
        .y(xup_or4_0_y));
  design_or_and_xup_or4_0_1 xup_or4_1
       (.a(a_0_1),
        .b(a_0_2),
        .c(a_0_3),
        .d(xup_inv_3_y),
        .y(xup_or4_1_y));
endmodule
