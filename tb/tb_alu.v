`timescale 1ns/1ps
// Self-checking testbench for the 8-bit ALU
module tb_alu;
    reg  [7:0] A, B;
    reg  [2:0] Sel;
    wire [7:0] Result;
    wire       CarryOut, Zero;
    integer    errors = 0;

    alu uut (.A(A), .B(B), .Sel(Sel), .Result(Result), .CarryOut(CarryOut), .Zero(Zero));

    task apply(input [7:0] a, input [7:0] b, input [2:0] s,
               input [7:0] exp_res, input exp_c, input exp_z,
               input [127:0] name);
        begin
            A = a; B = b; Sel = s; #10;
            if (Result !== exp_res || CarryOut !== exp_c || Zero !== exp_z) begin
                errors = errors + 1;
                $display("FAIL %0s: Result=%b C=%b Z=%b (expected %b %b %b)",
                         name, Result, CarryOut, Zero, exp_res, exp_c, exp_z);
            end else
                $display("PASS %0s: Result=%b C=%b Z=%b", name, Result, CarryOut, Zero);
        end
    endtask

    initial begin
        $dumpfile("alu.vcd");
        $dumpvars(0, tb_alu);

        //    A          B          Sel     Result     C    Z    name
        apply(8'd15,     8'd10,     3'b000, 8'd25,     1'b0, 1'b0, "ADD 15+10");
        apply(8'd20,     8'd5,      3'b001, 8'd15,     1'b0, 1'b0, "SUB 20-5");
        apply(8'b11001100, 8'b10101010, 3'b010, 8'b10001000, 1'b0, 1'b0, "AND");
        apply(8'b11001100, 8'b10101010, 3'b011, 8'b11101110, 1'b0, 1'b0, "OR");
        apply(8'b11001100, 8'b10101010, 3'b100, 8'b01100110, 1'b0, 1'b0, "XOR");
        apply(8'd0,      8'd0,      3'b000, 8'd0,      1'b0, 1'b1, "ZERO flag");
        apply(8'd255,    8'd1,      3'b000, 8'd0,      1'b1, 1'b1, "ADD overflow");
        apply(8'd5,      8'd20,     3'b001, 8'd241,    1'b1, 1'b0, "SUB borrow");
        apply(8'd7,      8'd7,      3'b001, 8'd0,      1'b0, 1'b1, "SUB equal");
        apply(8'hAA,     8'h55,     3'b111, 8'd0,      1'b0, 1'b1, "Invalid Sel");

        if (errors == 0) $display("ALL TESTS PASSED");
        else             $display("%0d TEST(S) FAILED", errors);
        $finish;
    end
endmodule
