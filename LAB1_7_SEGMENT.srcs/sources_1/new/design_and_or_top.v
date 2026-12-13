`timescale 1 ps / 1 ps

module design_and_or_top(
    input sw0,
    input sw1,
    input sw2,
    input sw3,
    output y_0,
    output y_1,
    output y_2,
    output y_3,
    output y_4,
    output y_5,
    output y_6,
    output seg0
);

    // 致能 EGO1 最右邊的七段顯示器 (G6 腳位高電位點亮)
    assign seg0 = 1'b1;

    design_and_or_wrapper u_bd_wrapper (
        .sw0(sw0),
        .sw1(sw1),
        .sw2(sw2),
        .sw3(sw3),
        .y_0(y_0),
        .y_1(y_1),
        .y_2(y_2),
        .y_3(y_3),
        .y_4(y_4),
        .y_5(y_5),
        .y_6(y_6)
    );

endmodule
