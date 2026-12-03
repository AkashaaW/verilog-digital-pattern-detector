
`timescale 1ns/1ps

module tb_piso;

    reg clk;
    reg rst;
    reg load;
    reg shift_en;
    reg [3:0] parallel_in;

    wire serial_out;

    piso uut (
        .clk(clk),
        .rst(rst),
        .load(load),
        .shift_en(shift_en),
        .parallel_in(parallel_in),
        .serial_out(serial_out)
    );

    // Clock generation
    always #5 clk = ~clk;

    initial begin

        $dumpfile("piso.vcd");
        $dumpvars(0, tb_piso);

        clk = 0;
        rst = 1;
        load = 0;
        shift_en = 0;
        parallel_in = 4'b0000;

        // Reset
        @(negedge clk);
        rst = 0;

        // Load parallel data
        parallel_in = 4'b1010;
        load = 1;

        @(negedge clk);
        load = 0;

        // Shift out serial data
        shift_en = 1;

        repeat (4) begin
            $display("Serial Output: %b", serial_out);
            @(negedge clk);
        end

        shift_en = 0;

        $finish;

    end

endmodule
