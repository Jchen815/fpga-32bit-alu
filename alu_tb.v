module alu_tb;
    reg clk;
    reg [31:0] A;
    reg [31:0] B;
    reg [2:0]  op;
    reg [4:0]  shift_amt;

    wire [31:0] result;
    wire zero;
    wire carry;
    wire negative;
    wire overflow;

    alu uut(
        .clk      (clk),
        .A        (A),
        .B        (B),
        .op       (op),
        .shift_amt(shift_amt),
        .result   (result),
        .zero     (zero),
        .carry    (carry),
        .negative (negative),
        .overflow (overflow)
    );

    initial clk = 0;
    always #10 clk = ~clk;

    initial begin
        // ADD
        A = 32'd10; B = 32'd20; op = 3'b000; shift_amt = 0;
        #20;
        $display("ADD: %0d + %0d = %0d (carry=%b zero=%b)", A, B, result, carry, zero);

        // SUB
        A = 32'd20; B = 32'd10; op = 3'b001;
        #20;
        $display("SUB: %0d - %0d = %0d", A, B, result);

        // AND
        A = 32'hFF; B = 32'h0F; op = 3'b010;
        #20;
        $display("AND: %h & %h = %h", A, B, result);

        // OR
        A = 32'hF0; B = 32'h0F; op = 3'b011;
        #20;
        $display("OR: %h | %h = %h", A, B, result);

        // XOR
        A = 32'hFF; B = 32'hFF; op = 3'b100;
        #20;
        $display("XOR: %h ^ %h = %h (zero=%b)", A, B, result, zero);

        // NOT
        A = 32'h00000000; op = 3'b101;
        #20;
        $display("NOT: ~%h = %h", A, result);

        // Shift Left
        A = 32'd1; op = 3'b110; shift_amt = 4;
        #20;
        $display("SHL: %0d << %0d = %0d", A, shift_amt, result);

        // Shift Right
        A = 32'd16; op = 3'b111; shift_amt = 4;
        #20;
        $display("SHR: %0d >> %0d = %0d", A, shift_amt, result);

        // Zero flag
        A = 32'd0; B = 32'd0; op = 3'b000;
        #20;
        $display("ZERO: %0d + %0d = %0d (zero=%b)", A, B, result, zero);

        $finish;
    end

endmodule