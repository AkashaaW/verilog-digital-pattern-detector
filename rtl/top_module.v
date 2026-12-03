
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

    reg prev_div_clk;
    reg [1:0] control_state;

    // Controller states
    localparam WAIT_PRNG = 2'b00;
    localparam LOAD_DATA = 2'b01;
    localparam SHIFT_DATA = 2'b10;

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
            prev_div_clk <= 1'b0;
            control_state <= WAIT_PRNG;
        end

        else begin

            // Detect rising edge of divided clock
            prev_div_clk <= slow_clk;

            case (control_state)

                // Wait for a new PRNG update
                WAIT_PRNG: begin
                    load <= 1'b0;
                    shift_en <= 1'b0;

                    if (slow_clk && !prev_div_clk) begin
                        load <= 1'b1;
                        control_state <= LOAD_DATA;
                    end
                end

                // Load the PRNG output into PISO
                LOAD_DATA: begin
                    load <= 1'b0;
                    shift_en <= 1'b1;
                    bit_count <= 3'd0;

                    control_state <= SHIFT_DATA;
                end

                // Shift out four serial bits
                SHIFT_DATA: begin
                    load <= 1'b0;
                    shift_en <= 1'b1;

                    if (bit_count == 3'd3) begin
                        shift_en <= 1'b0;
                        bit_count <= 3'd0;
                        control_state <= WAIT_PRNG;
                    end
                    else begin
                        bit_count <= bit_count + 1'b1;
                    end
                end

                default: begin
                    load <= 1'b0;
                    shift_en <= 1'b0;
                    bit_count <= 3'd0;
                    control_state <= WAIT_PRNG;
                end

            endcase
        end
    end

endmodule
