// tb_mac.v
`timescale 1ns/1ps
module tb_mac;
    parameter WIDTH = 16;
    reg clk, reset;
    reg [WIDTH-1:0] a, b;
    reg [2*WIDTH-1:0] acc_in;
    wire [2*WIDTH-1:0] acc_out;

    mac #(WIDTH) uut (
        .clk(clk),
        .reset(reset),
        .a(a),
        .b(b),
        .acc_in(acc_in),
        .acc_out(acc_out)
    );

    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin
        reset = 1;
        a = 0; b = 0; acc_in = 0;
        #10 reset = 0;

        a = 3; b = 4; acc_in = 0;
        #10 a = 2; b = 5; acc_in = acc_out;
        #10 a = 1; b = 10; acc_in = acc_out;

        #20 $stop;
    end
endmodule
