// Code your testbench here
// or browse Examples
`timescale 1ns/1ps

module tb_bin2gray;

    reg [3:0] B;
    wire [3:0] G;

    integer i;
    integer pass_count;
    integer fail_count;

    bin2gray uut (
        .B(B),
        .G(G)
    );

    initial begin
        $dumpfile("bin2gray.vcd");
        $dumpvars(0, tb_bin2gray);

        pass_count = 0;
        fail_count = 0;

        for (i = 0; i < 16; i = i + 1) begin
            B = i;
            #10;
            check_result((B >> 1) ^ B);
        end

        $display("------------------------------");
        $display("SIMULATION SUMMARY");
        $display("PASS COUNT = %0d", pass_count);
        $display("FAIL COUNT = %0d", fail_count);
        $display("------------------------------");

        $finish;
    end

    task check_result;
        input [3:0] expected;

        begin
            if (G === expected) begin
                $display("PASS: B=%b G=%b", B, G);
                pass_count = pass_count + 1;
            end
            else begin
                $display("FAIL: B=%b G=%b EXPECTED=%b",
                         B, G, expected);
                fail_count = fail_count + 1;
            end
        end
    endtask

endmodule