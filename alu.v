module alu
(
    input clk,            
    input  [31:0] A,
    input  [31:0] B,
    input  [2:0]  op,
    input  [4:0]  shift_amt,
    output reg [31:0] result,
    output reg zero,
    output reg carry,
    output reg negative,
    output reg overflow
);
    always @(posedge clk) begin
        // Defaults
        result   <= 32'b0;
        carry    <= 1'b0;
        overflow <= 1'b0;

        case(op)
            3'b000: begin // ADD
                result   <= A + B;
                carry    <= (A + B) >> 32;
                overflow <= (~A[31] & ~B[31] &  result[31]) |
                            ( A[31] &  B[31] & ~result[31]);
            end
            3'b001: begin // SUB
                result   <= A - B;
                carry    <= (A < B);
                overflow <= (~A[31] &  B[31] &  result[31]) |
                            ( A[31] & ~B[31] & ~result[31]);
            end
            3'b010: result <= A & B;        // AND
            3'b011: result <= A | B;        // OR
            3'b100: result <= A ^ B;        // XOR
            3'b101: result <= ~A;           // NOT
            3'b110: result <= A << shift_amt;            // SLL
            3'b111: result <= $signed(A) >>> shift_amt;  // SRA
            default: result <= 32'b0;
        endcase

        // Flags
        zero     <= (result == 32'b0);
        negative <= result[31];
    end

endmodule