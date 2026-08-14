module alu_8bit (
    input  [7:0] A,
    input  [7:0] B,
    input  [2:0] sel,
    output reg [7:0] result,
    output reg       carry
);

    always @(*) begin

        // Default values
        result = 8'b00000000;
        carry  = 1'b0;

        case (sel)

            // Addition
            3'b000: begin
                {carry, result} = A + B;
            end

            // Subtraction
            3'b001: begin
                result = A - B;
            end

            // AND
            3'b010: begin
                result = A & B;
            end

            // OR
            3'b011: begin
                result = A | B;
            end

            // XOR
            3'b100: begin
                result = A ^ B;
            end

            // NOT A
            3'b101: begin
                result = ~A;
            end

            // Increment A
            3'b110: begin
                result = A + 1'b1;
            end

            // Decrement A
            3'b111: begin
                result = A - 1'b1;
            end

            default: begin
                result = 8'b00000000;
                carry  = 1'b0;
            end

        endcase

    end

endmodule