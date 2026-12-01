module clock_divider #(
    parameter DIV_FACTOR = 4
)(
    input wire clk,
    input wire rst,
    output reg div_clk
);

    reg [31:0] counter;

    always @(posedge clk) begin
        if (rst) begin
            counter <= 0;
            div_clk <= 0;
        end
        else begin
            if (counter == (DIV_FACTOR/2 - 1)) begin
                counter <= 0;
                div_clk <= ~div_clk;
            end
            else begin
                counter <= counter + 1;
            end
        end
    end

endmodule