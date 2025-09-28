module processing_element #(
    parameter WIDTH = 8
)(
    input  wire clk,
    input  wire rst,
    input  wire [WIDTH-1:0] a_in,
    input  wire [WIDTH-1:0] b_in,
    output reg  [2*WIDTH-1:0] result
);

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            result <= {2*WIDTH{1'b0}};
        end else begin
            result <= a_in * b_in; // Simple multiply
        end
    end

endmodule

