module prng (
    input wire clk,
    input wire rst,
    output reg [3:0] q
);

    wire feedback;

    assign feedback = q[1] ^ q[0];

    always @(posedge clk) begin
        if (rst)
            q <= 4'b0001;
        else
            q <= {feedback, q[3:1]};
    end

endmodulemodule prng (
    input wire clk,
    input wire rst,
    output reg [3:0] q
);

    wire feedback;

    assign feedback = q[1] ^ q[0];

    always @(posedge clk) begin
        if (rst)
            q <= 4'b0001;
        else
            q <= {feedback, q[3:1]};
    end

endmodule