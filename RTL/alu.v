`timescale 1ns/1ps

module alu_8bit (
    input  [7:0] A,
    input  [7:0] B,
    input  [2:0] opcode,

    output reg [7:0] Out,
    output reg       Carry,
    output reg       Zero
);

always @(*) begin

    // Default values
    Out    = 8'b00000000;
    Carry = 1'b0;

    case (opcode)

        // ADD
        3'b000: begin
            {Carry, Out} = A + B;
        end

        // SUBTRACT
        3'b001: begin
            Out = A - B;
        end

        // AND
        3'b010: begin
            Out = A & B;
        end

        // OR
        3'b011: begin
            Out = A | B;
        end

        // XOR
        3'b100: begin
            Out = A ^ B;
        end

        // NOT
        3'b101: begin
            Out = ~A;
        end

        // SHIFT LEFT
        3'b110: begin
            Out = A << 1;
        end

        // SHIFT RIGHT
        3'b111: begin
            Out = A >> 1;
        end

        default: begin
            Out    = 8'b00000000;
            Carry = 1'b0;
        end

    endcase

    // Zero flag
    if (Out == 8'b00000000)
        Zero = 1'b1;
    else
        Zero = 1'b0;

end

endmodule
