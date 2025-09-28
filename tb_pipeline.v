// tb_pipeline.v
`timescale 1ns/1ps
module tb_pipeline;
    parameter WIDTH = 16;
    parameter STAGES = 4;

    reg clk, reset;
    reg [WIDTH-1:0] a, b;
    wire [2*WIDTH-1:0] result;

    mac_pipeline #(WIDTH, STAGES) uut (
        .clk(clk),
        .reset(reset),
        .a(a),
        .b(b),
        .result(result)
    );

    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin
        reset = 1; a = 0; b = 0;
        #10 reset = 0;

        a = 3; b = 4;
        #10 a = 2; b = 5;
        #10 a = 1; b = 10;
        #10 a = 4; b = 4;

        #50 $stop;
    end
endmodule
