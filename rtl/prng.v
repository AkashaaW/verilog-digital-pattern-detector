module prng (
    input wire clk,
    input wire rst,
    output reg [3:0] q
);

    wire feedback;

    // XOR feedback
    assign feedback = q[1] ^ q[0];

    // Sequential logic
    always @(posedge clk) begin
        if (rst)
            q <= 4'b0001;  // Initial seed
        else
            q <= {feedback, q[3:1]};
    end

endmodule