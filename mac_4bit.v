module mac_4bit (
    input clk,
    input rst,
    input [3:0] A,
    input [3:0] B,
    output reg [8:0] result
);

    // Stage 1 register
    reg [7:0] mult_reg;

    // Multiply (combinational)
    wire [7:0] mult_out;
    assign mult_out = A * B;

    // Pipeline Stage 1
    always @(posedge clk or posedge rst) begin
        if (rst)
            mult_reg <= 8'd0;
        else
            mult_reg <= mult_out;
    end

    // Stage 2: Accumulate
    always @(posedge clk or posedge rst) begin
        if (rst)
            result <= 9'd0;
        else
            result <= result + mult_reg;
    end

endmodule
