`timescale 1ns/1ps

module tb_alu_8bit;

    // Inputs to ALU
    reg [7:0] A;
    reg [7:0] B;
    reg [2:0] opcode;

    // Outputs from ALU
    wire [7:0] Out;
    wire       Carry;
    wire       Zero;

    // --------------------------------
    // Instantiate ALU
    // --------------------------------

    alu_8bit DUT (
        .A(A),
        .B(B),
        .opcode(opcode),
        .Out(Out),
        .Carry(Carry),
        .Zero(Zero)
    );

    // --------------------------------
    // Test
    // --------------------------------

    initial begin

        $display("========================================");
        $display("        8-BIT ALU TESTBENCH");
        $display("========================================");


        // =================================
        // ADD
        // =================================

        A = 8'h05;
        B = 8'h03;
        opcode = 3'b000;

        #10;

        $display("ADD : A=%h B=%h Out=%h Carry=%b Zero=%b",
                  A, B, Out, Carry, Zero);


        // ADD with Carry
        A = 8'hFF;
        B = 8'h01;
        opcode = 3'b000;

        #10;

        $display("ADD : A=%h B=%h Out=%h Carry=%b Zero=%b",
                  A, B, Out, Carry, Zero);


        // =================================
        // SUBTRACT
        // =================================

        A = 8'h05;
        B = 8'h03;
        opcode = 3'b001;

        #10;

        $display("SUB : A=%h B=%h Out=%h Carry=%b Zero=%b",
                  A, B, Out, Carry, Zero);


        // =================================
        // AND
        // =================================

        A = 8'hAA;
        B = 8'h55;
        opcode = 3'b010;

        #10;

        $display("AND : A=%h B=%h Out=%h Carry=%b Zero=%b",
                  A, B, Out, Carry, Zero);


        // =================================
        // OR
        // =================================

        A = 8'hAA;
        B = 8'h55;
        opcode = 3'b011;

        #10;

        $display("OR  : A=%h B=%h Out=%h Carry=%b Zero=%b",
                  A, B, Out, Carry, Zero);


        // =================================
        // XOR
        // =================================

        A = 8'hAA;
        B = 8'h55;
        opcode = 3'b100;

        #10;

        $display("XOR : A=%h B=%h Out=%h Carry=%b Zero=%b",
                  A, B, Out, Carry, Zero);


        // =================================
        // NOT
        // =================================

        A = 8'hAA;
        B = 8'h00;
        opcode = 3'b101;

        #10;

        $display("NOT : A=%h B=%h Out=%h Carry=%b Zero=%b",
                  A, B, Out, Carry, Zero);


        // =================================
        // SHIFT LEFT
        // =================================

        A = 8'b00000011;
        B = 8'b00000000;
        opcode = 3'b110;

        #10;

        $display("SLL : A=%b Out=%b Carry=%b Zero=%b",
                  A, Out, Carry, Zero);


        // =================================
        // SHIFT RIGHT
        // =================================

        A = 8'b10000000;
        B = 8'b00000000;
        opcode = 3'b111;

        #10;

        $display("SRL : A=%b Out=%b Carry=%b Zero=%b",
                  A, Out, Carry, Zero);


        // =================================
        // ZERO FLAG TEST
        // =================================

        A = 8'hAA;
        B = 8'hAA;
        opcode = 3'b100;

        #10;

        $display("ZERO: A=%h B=%h Out=%h Carry=%b Zero=%b",
                  A, B, Out, Carry, Zero);


        // =================================
        // END
        // =================================

        #10;

        $display("========================================");
        $display("        SIMULATION COMPLETED");
        $display("========================================");

        $finish;

    end

endmodule
