`timescale 1ns/1ps
module matrix_multiply_top #(
    parameter WIDTH = 8,
    parameter SIZE  = 4
)(
    input  wire clk,
    input  wire rst,
    output wire [2*WIDTH*SIZE*SIZE-1:0] result
);

    // -----------------------
    // Matrices
    // -----------------------
    reg [WIDTH-1:0] A [0:SIZE-1][0:SIZE-1];
    reg [WIDTH-1:0] B [0:SIZE-1][0:SIZE-1];
    reg [WIDTH-1:0] tmp_a [0:SIZE*SIZE-1];
    reg [WIDTH-1:0] tmp_b [0:SIZE*SIZE-1];

    wire [WIDTH*SIZE-1:0] a_in_flat [0:SIZE-1];
    wire [WIDTH*SIZE-1:0] b_in_flat [0:SIZE-1];
    wire [2*WIDTH*SIZE-1:0] row_result [0:SIZE-1];

    integer i,j;

    initial begin
        $readmemb("bram_a.mem", tmp_a);
        $readmemb("bram_b.mem", tmp_b);
        for(i=0;i<SIZE;i=i+1)
            for(j=0;j<SIZE;j=j+1) begin
                A[i][j] = tmp_a[i*SIZE+j];
                B[i][j] = tmp_b[i*SIZE+j];
            end
    end

    // -----------------------
    // Flatten rows and columns
    // -----------------------
    genvar gi, gj;
    generate
        for(gi=0; gi<SIZE; gi=gi+1) begin : FLATTEN
            for(gj=0; gj<SIZE; gj=gj+1) begin
                assign a_in_flat[gi][(gj+1)*WIDTH-1 -: WIDTH] = A[gi][gj];
                assign b_in_flat[gi][(gj+1)*WIDTH-1 -: WIDTH] = B[gj][gi];
            end
        end
    endgenerate

    // -----------------------
    // Instantiate systolic array per row
    // -----------------------
    genvar gr;
    generate
        for(gr=0; gr<SIZE; gr=gr+1) begin : ROW_SYSTOLIC
            systolic_array #(
                .WIDTH(WIDTH),
                .SIZE(SIZE)
            ) systolic_inst (
                .clk(clk),
                .rst(rst),
                .a_in(a_in_flat[gr]),
                .b_in(b_in_flat[gr]),
                .result(row_result[gr])
            );
        end
    endgenerate

    // -----------------------
    // Flatten result
    // -----------------------
    genvar grf;
    generate
        for(grf=0; grf<SIZE; grf=grf+1) begin : RESULT_FLATTEN
            assign result[(grf+1)*2*WIDTH*SIZE-1 -: 2*WIDTH*SIZE] = row_result[grf];
        end
    endgenerate

endmodule
