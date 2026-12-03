
module top_module (
    input wire clk,
    input wire rst,
    output wire Y
);

    // Internal signals
    wire slow_clk;
    wire [3:0] prng_data;
    wire serial_data;

    reg load;
    reg shift_en;
    reg [2:0] bit_count;

    // 1. Clock Divider
    clock_divider #(
        .DIV_FACTOR(4)
    ) clk_div (
        .clk(clk),
        .rst(rst),
        .div_clk(slow_clk)
    );

    // 2. PRNG
    prng random_generator (
        .clk(slow_clk),
        .rst(rst),
        .q(prng_data)
    );

    // 3. PISO Shift Register
    piso shift_register (
        .clk(clk),
        .rst(rst),
        .load(load),
        .shift_en(shift_en),
        .parallel_in(prng_data),
        .serial_out(serial_data)
    );

    // 4. Sequence Detector
    sequence_detector detector (
        .clk(clk),
        .rst(rst),
        .X(serial_data),
        .Y(Y)
    );

    // 5. Control Logic
    always @(posedge clk) begin
        if (rst) begin
            load <= 1'b0;
            shift_en <= 1'b0;
            bit_count <= 3'd0;
        end
        else begin
            if (bit_count == 3'd0) begin
                load <= 1'b1;
                shift_en <= 1'b0;
                bit_count <= 3'd1;
            end
            else if (bit_count == 3'd1) begin
                load <= 1'b0;
                shift_en <= 1'b1;
                bit_count <= 3'd2;
            end
            else if (bit_count < 3'd5) begin
                load <= 1'b0;
                shift_en <= 1'b1;
                bit_count <= bit_count + 1'b1;
            end
            else begin
                load <= 1'b1;
                shift_en <= 1'b0;
                bit_count <= 3'd1;
            end
        end
    end

endmodule
