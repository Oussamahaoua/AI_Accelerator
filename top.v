module top #(parameter N = 4, DATA_WIDTH = 8) (
    input  wire                   clk,       // system clock
    input  wire                   reset,     // async reset
    input  wire                   start,     // start signal
    input  wire signed [DATA_WIDTH-1:0] A [0:N-1][0:N-1], // input matrix A
    input  wire signed [DATA_WIDTH-1:0] B [0:N-1][0:N-1], // input matrix B
    output reg  signed [2*DATA_WIDTH-1:0] C [0:N-1][0:N-1], // output matrix C
    output reg                    done       // computation done flag
);
endmodule
