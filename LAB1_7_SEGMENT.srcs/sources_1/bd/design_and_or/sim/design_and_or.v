//Copyright 1986-2019 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2019.1 (win64) Build 2552052 Fri May 24 14:49:42 MDT 2019
//Date        : Tue Nov 10 01:46:08 2026
//Host        : JIM-LENOVO running 64-bit major release  (build 9200)
//Command     : generate_target design_and_or.bd
//Design      : design_and_or
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CORE_GENERATION_INFO = "design_and_or,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=design_and_or,x_ipVersion=1.00.a,x_ipLanguage=VERILOG,numBlks=26,numReposBlks=26,numNonXlnxBlks=0,numHierBlks=0,maxHierDepth=0,numSysgenBlks=0,numHlsBlks=0,numHdlrefBlks=0,numPkgbdBlks=0,bdsource=USER,synth_mode=OOC_per_IP}" *) (* HW_HANDOFF = "design_and_or.hwdef" *) 
module design_and_or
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

  wire sw0_1;
  wire sw1_1;
  wire sw2_1;
  wire sw3_1;
  wire xup_and2_0_y;
  wire xup_and2_10_y;
  wire xup_and2_11_y;
  wire xup_and2_12_y;
  wire xup_and2_13_y;
  wire xup_and2_14_y;
  wire xup_and2_1_y;
  wire xup_and2_2_y;
  wire xup_and2_3_y;
  wire xup_and2_4_y;
  wire xup_and2_5_y;
  wire xup_and2_6_y;
  wire xup_and2_7_y;
  wire xup_and2_8_y;
  wire xup_and2_9_y;
  wire xup_and3_0_y;
  wire xup_inv_1_y;
  wire xup_inv_2_y;
  wire xup_inv_3_y;
  wire xup_or2_0_y;
  wire xup_or3_0_y;
  wire xup_or3_1_y;
  wire xup_or4_0_y;
  wire xup_or4_1_y;
  wire xup_or4_2_y;
  wire xup_or5_0_y;

  assign sw0_1 = sw0;
  assign sw1_1 = sw1;
  assign sw2_1 = sw2;
  assign sw3_1 = sw3;
  assign y_0 = xup_or4_0_y;
  assign y_1 = xup_or3_0_y;
  assign y_2 = xup_or3_1_y;
  assign y_3 = xup_or5_0_y;
  assign y_4 = xup_or2_0_y;
  assign y_5 = xup_or4_1_y;
  assign y_6 = xup_or4_2_y;
  design_and_or_xup_and2_0_0 xup_and2_0
       (.a(sw1_1),
        .b(sw3_1),
        .y(xup_and2_0_y));
  design_and_or_xup_and2_1_0 xup_and2_1
       (.a(xup_inv_1_y),
        .b(xup_inv_3_y),
        .y(xup_and2_1_y));
  design_and_or_xup_and2_10_0 xup_and2_10
       (.a(sw1_1),
        .b(xup_inv_2_y),
        .y(xup_and2_10_y));
  design_and_or_xup_and2_11_0 xup_and2_11
       (.a(sw1_1),
        .b(xup_inv_3_y),
        .y(xup_and2_11_y));
  design_and_or_xup_and2_12_0 xup_and2_12
       (.a(xup_inv_1_y),
        .b(sw2_1),
        .y(xup_and2_12_y));
  design_and_or_xup_and2_13_0 xup_and2_13
       (.a(sw1_1),
        .b(xup_inv_2_y),
        .y(xup_and2_13_y));
  design_and_or_xup_and2_14_0 xup_and2_14
       (.a(sw2_1),
        .b(xup_inv_3_y),
        .y(xup_and2_14_y));
  design_and_or_xup_and2_2_0 xup_and2_2
       (.a(xup_inv_2_y),
        .b(xup_inv_3_y),
        .y(xup_and2_2_y));
  design_and_or_xup_and2_3_0 xup_and2_3
       (.a(sw2_1),
        .b(sw3_1),
        .y(xup_and2_3_y));
  design_and_or_xup_and2_4_0 xup_and2_4
       (.a(xup_inv_1_y),
        .b(xup_inv_3_y),
        .y(xup_and2_4_y));
  design_and_or_xup_and2_5_0 xup_and2_5
       (.a(xup_inv_1_y),
        .b(sw2_1),
        .y(xup_and2_5_y));
  design_and_or_xup_and2_6_0 xup_and2_6
       (.a(sw2_1),
        .b(xup_inv_3_y),
        .y(xup_and2_6_y));
  design_and_or_xup_and2_7_0 xup_and2_7
       (.a(xup_inv_1_y),
        .b(xup_inv_3_y),
        .y(xup_and2_7_y));
  design_and_or_xup_and2_8_0 xup_and2_8
       (.a(sw2_1),
        .b(xup_inv_3_y),
        .y(xup_and2_8_y));
  design_and_or_xup_and2_9_0 xup_and2_9
       (.a(xup_inv_2_y),
        .b(xup_inv_3_y),
        .y(xup_and2_9_y));
  design_and_or_xup_and3_0_0 xup_and3_0
       (.a(sw1_1),
        .b(xup_inv_2_y),
        .c(sw3_1),
        .y(xup_and3_0_y));
  design_and_or_xup_inv_1_0 xup_inv_1
       (.a(sw1_1),
        .y(xup_inv_1_y));
  design_and_or_xup_inv_2_0 xup_inv_2
       (.a(sw2_1),
        .y(xup_inv_2_y));
  design_and_or_xup_inv_3_0 xup_inv_3
       (.a(sw3_1),
        .y(xup_inv_3_y));
  design_and_or_xup_or2_0_0 xup_or2_0
       (.a(xup_and2_7_y),
        .b(xup_and2_8_y),
        .y(xup_or2_0_y));
  design_and_or_xup_or3_0_0 xup_or3_0
       (.a(xup_inv_1_y),
        .b(xup_and2_2_y),
        .c(xup_and2_3_y),
        .y(xup_or3_0_y));
  design_and_or_xup_or3_1_0 xup_or3_1
       (.a(sw1_1),
        .b(xup_inv_2_y),
        .c(sw3_1),
        .y(xup_or3_1_y));
  design_and_or_xup_or4_0_0 xup_or4_0
       (.a(sw0_1),
        .b(sw2_1),
        .c(xup_and2_0_y),
        .d(xup_and2_1_y),
        .y(xup_or4_0_y));
  design_and_or_xup_or4_1_0 xup_or4_1
       (.a(sw0_1),
        .b(xup_and2_9_y),
        .c(xup_and2_10_y),
        .d(xup_and2_11_y),
        .y(xup_or4_1_y));
  design_and_or_xup_or4_2_0 xup_or4_2
       (.a(sw0_1),
        .b(xup_and2_12_y),
        .c(xup_and2_13_y),
        .d(xup_and2_14_y),
        .y(xup_or4_2_y));
  design_and_or_xup_or5_0_0 xup_or5_0
       (.a(sw0_1),
        .b(xup_and2_4_y),
        .c(xup_and2_5_y),
        .d(xup_and2_6_y),
        .e(xup_and3_0_y),
        .y(xup_or5_0_y));
endmodule
