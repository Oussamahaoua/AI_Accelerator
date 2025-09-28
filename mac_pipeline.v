// mac_pipeline.v
module mac_pipeline #(parameter WIDTH = 8, parameter STAGES = 4) (
    input  wire clk,
    input  wire reset,
    input  wire [WIDTH-1:0] a,
    input  wire [WIDTH-1:0] b,
    output wire [2*WIDTH-1:0] result
);

    reg [WIDTH-1:0] a_pipe [0:STAGES-1];
    reg [WIDTH-1:0] b_pipe [0:STAGES-1];
    reg [2*WIDTH-1:0] sum_pipe [0:STAGES-1];

    integer i;
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            for (i=0; i<STAGES; i=i+1) begin
                a_pipe[i] <= 0;
                b_pipe[i] <= 0;
                sum_pipe[i] <= 0;
            end
        end else begin
            a_pipe[0] <= a;
            b_pipe[0] <= b;
            sum_pipe[0] <= a * b;
            for (i=1; i<STAGES; i=i+1) begin
                a_pipe[i] <= a_pipe[i-1];
                b_pipe[i] <= b_pipe[i-1];
                sum_pipe[i] <= sum_pipe[i-1] + (a_pipe[i] * b_pipe[i]);
            end
        end
    end

    assign result = sum_pipe[STAGES-1];

endmodule
