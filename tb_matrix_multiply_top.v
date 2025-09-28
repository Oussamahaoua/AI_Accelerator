`timescale 1ns/1ps
module tb_matrix_multiply_top;

    parameter WIDTH = 8;
    parameter SIZE  = 4;

    reg clk;
    reg rst;
    wire [2*WIDTH*SIZE*SIZE-1:0] result;

    // -----------------------
    // Instantiate DUT
    // -----------------------
    matrix_multiply_top #(
        .WIDTH(WIDTH),
        .SIZE(SIZE)
    ) uut (
        .clk(clk),
        .rst(rst),
        .result(result)
    );

    // -----------------------
    // Clock generation
    // -----------------------
    initial clk = 0;
    always #5 clk = ~clk;  // 10ns clock

    // -----------------------
    // Reset
    // -----------------------
    initial begin
        rst = 1;
        #15;
        rst = 0;
    end

    // -----------------------
    // Wait and display result
    // -----------------------
    integer i, j;
    reg [2*WIDTH-1:0] row_elem;
    initial begin
        #50; // wait for systolic array to compute

        $display("===== RESULT MATRIX C =====");
        for(i=0;i<SIZE;i=i+1) begin
            $write("Row %0d: ", i);
            for(j=0;j<SIZE;j=j+1) begin
                row_elem = result[(i*SIZE+j+1)*2*WIDTH-1 -: 2*WIDTH];
                $write("%0d ", row_elem);
            end
            $write("\n");
        end
        $display("===========================");
        $stop;
    end

endmodule