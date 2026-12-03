
module sequence_detector (
    input wire clk,
    input wire rst,
    input wire X,
    output reg Y
);

    // State encoding
    parameter S0 = 2'b00;
    parameter S1 = 2'b01;
    parameter S2 = 2'b10;
    parameter S3 = 2'b11;

    reg [1:0] state;
    reg [1:0] next_state;

    // State register
    always @(posedge clk) begin
        if (rst)
            state <= S0;
        else
            state <= next_state;
    end

    // Next-state and output logic
    always @(*) begin

        next_state = state;
        Y = 1'b0;

        case (state)

            S0: begin
                if (X == 1'b0)
                    next_state = S0;
                else
                    next_state = S1;
            end

            S1: begin
                if (X == 1'b0)
                    next_state = S2;
                else
                    next_state = S1;
            end

            S2: begin
                if (X == 1'b0)
                    next_state = S0;
                else
                    next_state = S3;
            end

            S3: begin
                if (X == 1'b0) begin
                    next_state = S0;
                    Y = 1'b1;
                end
                else
                    next_state = S1;
            end

            default: begin
                next_state = S0;
                Y = 1'b0;
            end

        endcase

    end

endmodule
