// Lab 5 - FPGA Pipelined MIPS processor
// Team Contributions:
// Zach Scheve - %
// Madi Huda - %
// Trevor Fife - %
//
// Lab 5 integration:
// -ClkDiv
// -Top-Level
// -Seven-Segment display
// -Constraints
// -Post-Implementation Timing


`timescale 1ns / 1ps

module TopLevel(Clk, Reset, out7, en_out, dp);

    input Clk, Reset;
    output [6:0] out7;
    output [3:0] en_out;
    output wire dp;

    wire ClkOut;
    wire [31:0] PCVal;
    wire [31:0] Instruction;
    wire [31:0] RegisterWriteData;
    wire [31:0] V0;
    wire [31:0] V1;

    // Slow clock for the processor
    ClkDiv m1(
        .Clk(Clk),
        .Rst(1'b0),
        .ClkOut(ClkOut)
    );

    // Pipelined datapath with coordinate outputs
    PipelinedDatapath m3(
        .Clk(ClkOut),
        .Reset(Reset),
        .PC(PCVal),
        .Instruction(Instruction),
        .RegisterWriteData(RegisterWriteData),
        .V0(V0),
        .V1(V1)
    );

    // Display X on the left and Y on the right
    two2DigitDisplay m2(
        .Clk(Clk),
        .NumberA(V1[7:0]),
        .NumberB(V0[7:0]),
        .out7(out7),
        .en_out(en_out),
        .dp(dp)
    );

endmodule
