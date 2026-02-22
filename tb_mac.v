
`timescale 1ns/1ps

module tb_mac;

    reg clk;
    reg rst;
    reg [3:0] A;
    reg [3:0] B;
    wire [8:0] result;

    mac_4bit uut (
        .clk(clk),
        .rst(rst),
        .A(A),
        .B(B),
        .result(result)
    );

    // Clock generation
    always #5 clk = ~clk;

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_mac);

        $display("Time\tclk\trst\tA\tB\tresult");
        $monitor("%0t\t%b\t%b\t%d\t%d\t%d", 
                  $time, clk, rst, A, B, result);

        clk = 0;
        rst = 1;
        A = 0;
        B = 0;

        #10 rst = 0;

        A = 3; B = 2;   // 6
        #10;
        A = 4; B = 3;   // 12
        #10;
        A = 2; B = 5;   // 10
        #50;

        $finish;
    end

endmodule
