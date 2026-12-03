`timescale 1ns/1ps

module tb_top_module;

    // Inputs
    reg clk;
    reg rst;

    // Output
    wire Y;

    // Instantiate top module
    top_module uut (
        .clk(clk),
        .rst(rst),
        .Y(Y)
    );

    // Generate normal clock (10 ns period)
    initial begin
        clk = 1'b0;
        forever #5 clk = ~clk;
    end

    // Apply reset and run simulation
    initial begin
        $dumpfile("simulation/top_module.vcd");
        $dumpvars(0, tb_top_module);

        $monitor("Time = %0t | Reset = %b | PRNG = %b | Serial = %b | Y = %b",
                 $time, rst, uut.prng_data, uut.serial_data, Y);

        // Apply reset
        rst = 1'b1;
        #20;

        rst = 1'b0;

        // Run the system
        #1000;

        $display("Simulation completed.");
        $finish;
    end

endmodule