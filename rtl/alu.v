// 8-bit ALU: addition, subtraction, AND, OR, XOR
// Sel: 000 ADD | 001 SUB | 010 AND | 011 OR | 100 XOR | others -> 0
module alu (
    input      [7:0] A,
    input      [7:0] B,
    input      [2:0] Sel,
    output reg [7:0] Result,
    output reg       CarryOut,   // carry (ADD) / borrow (SUB); 0 for logic ops
    output           Zero        // 1 when Result == 0
);

    always @(*) begin
        case (Sel)
            3'b000:  {CarryOut, Result} = A + B;          // Addition
            3'b001:  {CarryOut, Result} = A - B;          // Subtraction (bit 8 = borrow)
            3'b010:  {CarryOut, Result} = {1'b0, A & B};  // AND
            3'b011:  {CarryOut, Result} = {1'b0, A | B};  // OR
            3'b100:  {CarryOut, Result} = {1'b0, A ^ B};  // XOR
            default: {CarryOut, Result} = 9'b0;           // Undefined opcode
        endcase
    end

    assign Zero = (Result == 8'b0);

endmodule
