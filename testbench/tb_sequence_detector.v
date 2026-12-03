
`timescale 1ns/1ps

module tb_sequence_detector;

    reg clk;
    reg rst;
    reg X;

    wire Y;

    // Instantiate FSM
    sequence_detector uut (
        .clk(clk),
        .rst(rst),
        .X(X),
        .Y(Y)
    );

    // Clock generation
    always #5 clk = ~clk;

    // Apply one input bit
    task send_bit;
        input bit_value;
        begin
            @(negedge clk);
            X = bit_value;

            #1;
            $display("Input X = %b | Output Y = %b", X, Y);

            @(posedge clk);
            #1;
        end
    endtask

    initial begin

        $dumpfile("sequence_detector.vcd");
        $dumpvars(0, tb_sequence_detector);

        clk = 0;
        rst = 1;
        X = 0;

        // Reset FSM
        @(negedge clk);
        rst = 0;

        // Apply pattern 1010
        send_bit(1);
        send_bit(0);
        send_bit(1);
        send_bit(0);

        // Apply another sequence
        send_bit(1);
        send_bit(0);
        send_bit(1);
        send_bit(1);

        $finish;

    end

endmodule
