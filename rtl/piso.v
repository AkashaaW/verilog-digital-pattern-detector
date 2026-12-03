
module piso (
    input wire clk,
    input wire rst,
    input wire load,
    input wire shift_en,
    input wire [3:0] parallel_in,
    output wire serial_out
);

    reg [3:0] data_reg;

    // Serial output: MSB first
    assign serial_out = data_reg[3];

    always @(posedge clk) begin

        if (rst)
            data_reg <= 4'b0000;

        else if (load)
            data_reg <= parallel_in;

        else if (shift_en)
            data_reg <= {data_reg[2:0], 1'b0};

    end

endmodule
