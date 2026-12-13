//Copyright 1986-2019 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2019.1 (win64) Build 2552052 Fri May 24 14:49:42 MDT 2019
//Date        : Tue Nov 10 01:46:08 2026
//Host        : JIM-LENOVO running 64-bit major release  (build 9200)
//Command     : generate_target design_and_or_wrapper.bd
//Design      : design_and_or_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module design_and_or_wrapper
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

  wire sw0;
  wire sw1;
  wire sw2;
  wire sw3;
  wire y_0;
  wire y_1;
  wire y_2;
  wire y_3;
  wire y_4;
  wire y_5;
  wire y_6;

  design_and_or design_and_or_i
       (.sw0(sw0),
        .sw1(sw1),
        .sw2(sw2),
        .sw3(sw3),
        .y_0(y_0),
        .y_1(y_1),
        .y_2(y_2),
        .y_3(y_3),
        .y_4(y_4),
        .y_5(y_5),
        .y_6(y_6));
endmodule
