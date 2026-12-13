`timescale 1ns / 1ps

module lab1_tb();

    // Inputs: sw0(A, MSB) ~ sw3(D, LSB)
    reg sw0;
    reg sw1;
    reg sw2;
    reg sw3;

    // Outputs: y_0(a) ~ y_6(g)
    wire y_0;
    wire y_1;
    wire y_2;
    wire y_3;
    wire y_4;
    wire y_5;
    wire y_6;

    // Instantiate the Unit Under Test (UUT)
    design_or_and_wrapper UUT (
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

    initial begin
        // 0: 0000 -> a~g = 1111110
        sw0 = 0; sw1 = 0; sw2 = 0; sw3 = 0;
        #20;
        // 1: 0001 -> a~g = 0110000
        sw0 = 0; sw1 = 0; sw2 = 0; sw3 = 1;
        #20;
        // 2: 0010 -> a~g = 1101101
        sw0 = 0; sw1 = 0; sw2 = 1; sw3 = 0;
        #20;
        // 3: 0011 -> a~g = 1111001
        sw0 = 0; sw1 = 0; sw2 = 1; sw3 = 1;
        #20;
        // 4: 0100 -> a~g = 0110011
        sw0 = 0; sw1 = 1; sw2 = 0; sw3 = 0;
        #20;
        // 5: 0101 -> a~g = 1011011
        sw0 = 0; sw1 = 1; sw2 = 0; sw3 = 1;
        #20;
        // 6: 0110 -> a~g = 1011111
        sw0 = 0; sw1 = 1; sw2 = 1; sw3 = 0;
        #20;
        // 7: 0111 -> a~g = 1110000
        sw0 = 0; sw1 = 1; sw2 = 1; sw3 = 1;
        #20;
        // 8: 1000 -> a~g = 1111111
        sw0 = 1; sw1 = 0; sw2 = 0; sw3 = 0;
        #20;
        // 9: 1001 -> a~g = 1111011
        sw0 = 1; sw1 = 0; sw2 = 0; sw3 = 1;
        #20;

        $stop;
    end

endmodule
