`timescale 1ns/1ps

module tb_prng;

    reg clk;
    reg rst;
    wire [3:0] q;

    // Instantiate PRNG
    prng uut (
        .clk(clk),
        .rst(rst),
        .q(q)
    );

    // Generate clock (10 ns period)
    always #5 clk = ~clk;

    initial begin
        // Initialize inputs
        clk = 0;
        rst = 1;

        // Generate waveform file
        $dumpfile("prng.vcd");
        $dumpvars(0, tb_prng);

        // Apply reset
        #20;
        rst = 0;

        // Observe 15 clock cycles
        repeat (15) begin
            @(posedge clk);
            #1;
            $display("Time = %0t | q = %b", $time, q);
        end

        $finish;
    end

endmodule