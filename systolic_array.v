module systolic_array #(
    parameter WIDTH = 8,
    parameter SIZE  = 4
)(
    input  wire clk,
    input  wire rst,
    input  wire [WIDTH*SIZE-1:0] a_in,
    input  wire [WIDTH*SIZE-1:0] b_in,
    output wire [2*WIDTH*SIZE-1:0] result
);

    wire [WIDTH-1:0] a_wire [0:SIZE];
    wire [WIDTH-1:0] b_wire [0:SIZE];
    wire [2*WIDTH-1:0] sum_wire [0:SIZE];

    assign a_wire[0] = a_in;
    assign b_wire[0] = b_in;
    assign sum_wire[0] = 0;

    genvar i;
    generate
        for (i=0; i<SIZE; i=i+1) begin : PE_ROW
            processing_element #(.WIDTH(WIDTH)) pe (
                .clk(clk),
                .rst(rst),
                .a_in(a_wire[i]),
                .b_in(b_wire[i]),
                .sum_in(sum_wire[i]),
                .sum_out(sum_wire[i+1]),
                .a_out(a_wire[i+1]),
                .b_out(b_wire[i+1])
            );
            assign result[(i+1)*2*WIDTH-1 -: 2*WIDTH] = sum_wire[i+1];
        end
    endgenerate

endmodule
