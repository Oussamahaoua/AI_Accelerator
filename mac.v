// mac.v
module mac #(parameter WIDTH = 8) (
    input  wire clk,
    input  wire reset,
    input  wire [WIDTH-1:0] a,
    input  wire [WIDTH-1:0] b,
    input  wire [2*WIDTH-1:0] acc_in,
    output wire [2*WIDTH-1:0] acc_out
);
    mac_cell #(WIDTH) mac_unit (
        .clk(clk),
        .reset(reset),
        .a(a),
        .b(b),
        .acc_in(acc_in),
        .acc_out(acc_out)
    );
endmodule
