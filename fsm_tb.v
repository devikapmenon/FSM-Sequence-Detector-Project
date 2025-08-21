`timescale 1ns/1ps
module seq_detector_tb;

    reg clk, reset, in_bit;
    wire detected;

    seq_detector uut (.clk(clk), .reset(reset), .in_bit(in_bit), .detected(detected));

    // Clock generation
    always #5 clk = ~clk;  

    initial begin
        // Init
        clk = 0; reset = 1; in_bit = 0;
        #10 reset = 0;

        // Input sequence: 1011011
        in_bit = 1; #10;
        in_bit = 0; #10;
        in_bit = 1; #10;
        in_bit = 1; #10; // should detect here
        in_bit = 0; #10;
        in_bit = 1; #10;
        in_bit = 1; #10;

        #50 $finish;
    end

    initial begin
        $dumpfile("fsm.vcd");   // waveform file
        $dumpvars(0, seq_detector_tb);
    end

endmodule
