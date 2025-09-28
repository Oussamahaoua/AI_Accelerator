`timescale 1ns / 1ps

module tb_systolic_array;

    parameter SIZE  = 4;
    parameter WIDTH = 8;

    reg clk;
    reg rst;

    // Flattened inputs: each is SIZE*WIDTH bits wide
    reg [SIZE*WIDTH-1:0] a_in;
    reg [SIZE*WIDTH-1:0] b_in;

    // Flattened output: SIZE * 2*WIDTH bits wide
    wire [SIZE*2*WIDTH-1:0] result;

    integer i;

    // Instantiate the DUT
    systolic_array #(
        .SIZE(SIZE),
        .WIDTH(WIDTH)
    ) uut (
        .clk(clk),
        .rst(rst),
        .a_in(a_in),
        .b_in(b_in),
        .result(result)
    );

    // Clock generation: 10ns period
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // Test stimulus
    initial begin
        rst = 1;
        a_in = 0;
        b_in = 0;
        #20;
        rst = 0;

        // Load input vectors (packed)
        for (i = 0; i < SIZE; i = i + 1) begin
            // Assigning values 1, 2, 3, 4 for a_in elements
            a_in[i*WIDTH +: WIDTH] = i + 1;
            // Assigning values 2, 4, 6, 8 for b_in elements
            b_in[i*WIDTH +: WIDTH] = 2*(i + 1);
        end

        #100;

        // Display results
        for (i = 0; i < SIZE; i = i + 1) begin
            $display("result[%0d] = %d", i, result[(i+1)*2*WIDTH-1 -: 2*WIDTH]);
        end

        $stop;
    end

endmodule
