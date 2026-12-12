# ItAAITU2606as-1
-> Part A

That's my as1 work about first steps of assembly proggaming on NASM (Intel Syntax) using SASM IDE. Here I demonstrate how different int data sizec are declared in memory, how values are transfers beetwen memory and registers, and basic arithmethics yeah, that's hard 

Programm makes a:
- Declaration of 8-, 16-, 32-, and 64-bit variables in .data, along with a symbolic constant.
- Zero-extended and standard data transfers from memory into 64-bit registers MOVZX and MOV, followed by storing those values into uninitialized memory in .bss.
- Unsigned and signed arithmetic operations using registers, with all results saved in .bss and verified in the debugger.

- > Part B

- IDE: SASM
- Assembler: NASM 
- Architecture: x86-64 (64-bit mode)
- Syntax: NASM (Intel syntax)

- > Main Sections
- .data keeps the ints, const first var by build
- .bss keeps memory for new data by programm
- .text is main code, so main is point of the start, and xor and etc is the end of the programm

Cpu regs vs Memory: regs is so much faster than usual memory, but it's too small to keeping something in their memory, so memory is the main way to keep most part of the memory, and regs is for Cpu calculating
Rip and other regs: RIP (Rest in peace) is the reg for the next instructions, and other ones is the temporary memory for computering (My English is Englishing)

- > Part C

so, fastly i'll answer about bytes to quadwords

dp is one byte or 8 bits and in the assignment it uses like "byte_value db 0x2A"
dw - word, aka 2 bytes or 16 bits - "word_value dw 0x1234"
dd - double word, 4 bytes or 32 bits - "dword_value dd 0x12345678"
dq - quad words, 8 bytes and no way 64 bits - "qword_value dq 0x1122334455667788"
PS: first_number, second_number, and signed_number also use dq (8 bytes / 64 bits each).

Variable vs Const
- A variable has weight in the memory, hsa address, may be updated
- A constant takes no memory space and has no address; the assembler substitutes the literal value 3 (In the file)

Number Systems (Binary, Decimal, Hexadecimal)
- Decimal - 1-10, our Human system
- Binary - base 2, the main language of computers
- Hexadecimal - base 16, uses for short calling binary digits usally

Conversion of 42 (Decimal):
- Binary: 00101010
- Hex 0x2A

-> Signed and Unsigned ints
- Unsigned integers represent only non negative ones
- Signed integers can represent both positive and negative values
- How a negative integer is formed in two's complement: Invert all bits of the positive binary value (one's complement) and add 1. For example, in 64-bit representation:
  - signed_number = -37 is stored as 0xFFFFFFFFFFFFFFDB.
  - After adding 8, -29 is stored as 0xFFFFFFFFFFFFFFE3.

-> Little Endian 
x86-64 uses little-endian byte ordering, meaning the least significant byte (LSB) is stored at the lowest memory address, and the most significant byte (MSB) is stored at the highest address. This allows the CPU to read smaller widths (such as a byte or word) from the same base address without shifting offsets and simplifies multi-byte arithmetic.


- > Part D

MOV vs MOVZX
- Mov can move with trash if we load small soucre to bigger ones
- But MOVZX doesnt mobe with trash
- 32-bit to 64-bit behavior: For dword_value, mov ecx, dword [dword_value] is used because in x86-64 writing to a 32-bit register (ECX) automatically zero-extends into the upper 32 bits of RCX.

### Arithmetic Instructions Implemented
- ADD: Adds the source operand to the destination register
- SUB: Subtracts the source
- IMUL: Multiplication
- DIV: Performs unsigned division of the 128-bit pair RDX:RAX by the divisor (RBX). Before calling div rbx, RDX is cleared with xor rdx, rdx so RDX:RAX equals 125. After execution, RAX holds the quotient (15) and RDX holds the remainder (5).

### Expected vs. Actual Results

All expeted results are actual, so it means we did our job correctly :)
add: 133
sub: 117
imul: 15
div: 15 and 5
signed: -29

Screenshotes:
[docs/screenshots/registers.png]

[docs/screenshots/watches.png]

-> E: Instructions 

1. Open SASM IDE.
2. Go to Settings -> Build and configure:
   - Mode: x64
   - Assembler: NASM
3. Open src/numeric_inspector.asm.
4. To verify compilation and execution without errors, press F9 (*Build and run*).
5. To inspect registers and memory values:
   - Set a breakpoint on the xor eax, eax line before ret.
   - Press F5 (*Debug*) to run until the breakpoint.
   - Open Debug -> Show registers and Watches (adding sum_result, sub_result, mul_result, div_quotient, div_remainder, signed_result, and stored_).

-> F: fweelings
Yeah, that was kinda hard for me, cuz I reallt didn't knew bout Assembler even for a little bit, but I guess i did great job, but I guess need more practice for being more cooler ;)
