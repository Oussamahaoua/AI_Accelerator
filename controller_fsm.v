`timescale 1ns/1ps
module controller_fsm #(
    parameter WIDTH      = 8,
    parameter SIZE       = 4,
    parameter ADDR_WIDTH = 4
)(
    input  wire clk,
    input  wire rst,
    input  wire start,
    output reg done,

    // BRAM control signals
    output reg en_a,
    output reg en_b,
    output reg en_c,
    output reg we_c,
    output reg [ADDR_WIDTH-1:0] addr_a,
    output reg [ADDR_WIDTH-1:0] addr_b,
    output reg [ADDR_WIDTH-1:0] addr_c,

    // Systolic array output
    input  wire [2*WIDTH*SIZE-1:0] data_systolic
);

    // -----------------------
    // FSM states
    // -----------------------
    localparam IDLE    = 2'd0;
    localparam READ    = 2'd1;
    localparam COMPUTE = 2'd2;
    localparam WRITE   = 2'd3;

    reg [1:0] state, next_state;
    reg [ADDR_WIDTH-1:0] row, col;

    // -----------------------
    // State transition
    // -----------------------
    always @(posedge clk or posedge rst) begin
        if(rst)
            state <= IDLE;
        else
            state <= next_state;
    end

    always @(*) begin
        case(state)
            IDLE:    next_state = start ? READ : IDLE;
            READ:    next_state = COMPUTE;
            COMPUTE: next_state = WRITE;
            WRITE:   next_state = (row==SIZE-1 && col==SIZE-1) ? IDLE : READ;
            default: next_state = IDLE;
        endcase
    end

    // -----------------------
    // FSM outputs
    // -----------------------
    always @(posedge clk or posedge rst) begin
        if(rst) begin
            en_a   <= 0;
            en_b   <= 0;
            en_c   <= 0;
            we_c   <= 0;
            addr_a <= 0;
            addr_b <= 0;
            addr_c <= 0;
            row    <= 0;
            col    <= 0;
            done   <= 0;
        end else begin
            en_a <= 0;
            en_b <= 0;
            en_c <= 0;
            we_c <= 0;
            case(state)
                IDLE: begin
                    row <= 0;
                    col <= 0;
                    done <= 0;
                end
                READ: begin
                    en_a <= 1;
                    en_b <= 1;
                    addr_a <= row;
                    addr_b <= col;
                end
                COMPUTE: begin
                    // nothing
                end
                WRITE: begin
                    en_c <= 1;
                    we_c <= 1;
                    addr_c <= row*SIZE + col;
                    // increment counters
                    if(col == SIZE-1) begin
                        col <= 0;
                        row <= row + 1;
                    end else begin
                        col <= col + 1;
                    end
                    if(row==SIZE-1 && col==SIZE-1) done <= 1;
                end
            endcase
        end
    end

endmodule
