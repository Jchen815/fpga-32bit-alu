# 32-bit ALU with barrel shifter

A clocked datapath combines arithmetic, logic and shifting on 32-bit operands.

## How it works

Opcodes 0–7 select ADD, SUB, AND, OR, XOR, NOT, logical left shift and arithmetic right shift. `shift_amt` selects 0–31 places.

## Try it

Run `iverilog -g2012 -o alu_test alu.v alu_tb.v` followed by `vvp alu_test`. Check the flags separately. The zero and negative flags read the previous registered result.
