`timescale 1ns/1ps

module tb_alu_8bit;

    reg [7:0] A;
    reg [7:0] B;
    reg [2:0] sel;

    wire [7:0] result;
    wire carry;

    // Instantiate ALU
    alu_8bit uut (
        .A(A),
        .B(B),
        .sel(sel),
        .result(result),
        .carry(carry)
    );

    // Generate waveform
    initial begin
        $dumpfile("alu.vcd");
        $dumpvars(0, tb_alu_8bit);
    end

    // Monitor
    initial begin
        $monitor(
            "Time=%0t | A=%d | B=%d | SEL=%b | RESULT=%d | CARRY=%b",
            $time,
            A,
            B,
            sel,
            result,
            carry
        );
    end

    initial begin

        // Inputs
        A = 8'd25;
        B = 8'd10;

        // Addition
        sel = 3'b000;
        #10;

        // Subtraction
        sel = 3'b001;
        #10;

        // AND
        sel = 3'b010;
        #10;

        // OR
        sel = 3'b011;
        #10;

        // XOR
        sel = 3'b100;
        #10;

        // NOT A
        sel = 3'b101;
        #10;

        // Increment A
        sel = 3'b110;
        #10;

        // Decrement A
        sel = 3'b111;
        #10;

        $finish;

    end

endmodule