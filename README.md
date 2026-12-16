# Assignment 1: Numeric Data Inspector

## A. Project overview


The main goal of this assignment is to understand the basics of assembly language and how the CPU works with numbers.

In this project, I created a NASM program that declares different types of data, moves values between registers and memory, and performs basic arithmetic operations.

I used the SASM debugger to check the values and make sure that the calculations were correct.


## B. Environment and Program structure


| Component | Description |
|---|---|
| Operating System | Windows |
| IDE | SASM |
| Assembler | NASM |
| Architecture | x86-64 |
| Syntax | Intel |
| Debugger | GDB |

First, I created a simple program called `setup.asm` to check if SASM and NASM were working correctly.

![First Run](docs/screenshots/first-run.png)

## Program Structure

The main program contains three sections:

| Section | Purpose |
|---|---|
| .data | Stores initialized variables |
| .bss | Reserves memory for copies and results |
| .text | Contains program instructions |

The `global main` directive makes the main function available to the linker. The `main:` label marks the beginning of the main function.

Registers hold values that the CPU is currently working with, while memory stores variables and results.

## C. Data Representation

### Declared variables
| Variable | Directive | Value | Size |
|---|---|---|---|
| byte_value | db | 0x2A | 1 byte |
| word_value | dw | 0x1234 | 2 bytes |
| dword_value | dd | 0x12345678 | 4 bytes |
| qword_value | dq | 0x1122334455667788 | 8 bytes |
| first_number | dq | 125 | 8 bytes |
| second_number | dq | 8 | 8 bytes |
| signed_number | dq | -37 | 8 bytes |

I also declared a constant:

`MULTIPLIER equ 3`

A variable stores a value in memory and can be changed during execution. A constant defined with `equ` has a fixed value and does not reserve memory.

## Questions and Answers

### 1. What is the difference between binary, decimal, and hexadecimal?

These number systems use different bases.

| Number System | Base | Symbols |
|---|---|---|
| Binary | 2 | 0 and 1 |
| Decimal | 10 | 0-9 |
| Hexadecimal | 16 | 0-9 and A-F |

Binary is used to represent data inside computers. Decimal is used in everyday life, and hexadecimal makes binary values shorter and easier to read.

### 2. Convert 42 to binary and hexadecimal

| Number System | Value |
|---|---|
| Decimal | 42 |
| Binary | 00101010 |
| Hexadecimal | 0x2A |

### 3. How many bits are in each data type?

| Data Type | Directive | Bytes | Bits |
|---|---|---:|---:|
| Byte | db | 1 | 8 |
| Word | dw | 2 | 16 |
| Doubleword | dd | 4 | 32 |
| Quadword | dq | 8 | 64 |

### 4. What is the difference between signed and unsigned integers?

Unsigned integers can store zero and positive numbers.

Signed integers can store negative numbers as well.

For example, an unsigned 8-bit integer can store values from 0 to 255, while a signed 8-bit integer can store values from -128 to 127.

### 5. How does two's complement work?

Two's complement is used to represent negative integers.

To get a negative number, we invert all bits of the positive number and add 1.

Example for -29 using 8 bits:

| Step | Binary Value |
|---|---|
| Positive 29 | 00011101 |
| Invert the bits | 11100010 |
| Add 1 | 11100011 |

The 64-bit hexadecimal representation of -29 is:

`0xFFFFFFFFFFFFFFE3`

### 6. What is little-endian byte ordering?

In x86-64, the least significant byte is stored at the lowest memory address. This is called little-endian ordering.

It allows the lower part of a number to be accessed from the same starting address.

In my program, I used the following value:

`qword_value = 0x1122334455667788`

Its bytes are stored in memory in this order:

| Byte Offset | Value |
|---|---|
| 0 | 88 |
| 1 | 77 |
| 2 | 66 |
| 3 | 55 |
| 4 | 44 |
| 5 | 33 |
| 6 | 22 |
| 7 | 11 |

I checked the byte order using this GDB command:

`x/8xb &qword_value`

![Little Endian](docs/screenshots/little-endian.png)

### 7. What is the difference between registers and memory?

Registers are small and fast storage locations inside the CPU. They hold values used during calculations.

Memory stores program data, variables, and results. The CPU can load values from memory into registers and store them back after processing.

### 8. What does MOVZX do?

MOVZX loads a smaller value into a larger register and fills the upper bits with zeros.

For example:

`movzx rax, byte [byte_value]`

This instruction loads an 8-bit value into the 64-bit RAX register.

### 9. What is the difference between MOV and MOVZX?

MOV copies a value between compatible operands.

MOVZX copies a smaller value into a larger register and extends it with zeros.

Also, when a value is loaded into EAX in x86-64 mode, the upper 32 bits of RAX become zero.

### 10. What is the role of RIP and general-purpose registers?

RIP stores the address of the next instruction.

General-purpose registers are used to hold values and perform operations.

In my program:

| Register | Purpose |
|---|---|
| RAX | Stores values and calculation results |
| RBX | Stores the second operand |
| RDX | Used during division |
| RBP | Used for the stack frame |
| RSP | Points to the top of the stack |

## D.  Implementation and Results
### Data Transfer
I used MOV and MOVZX to load the declared values into registers and save their copies in the .bss section.

| Variable | Copied Value |
|---|---|
| copy_byte | 0x2A |
| copy_word | 0x1234 |
| copy_dword | 0x12345678 |
| copy_qword | 0x1122334455667788 |
| copy_first | 125 |
| copy_second | 8 |
| copy_signed | -37 |

I inspected the copied values using:

`x/7gx &copy_byte`

![Memory Copies](docs/screenshots/memory-copies.png)

### Register Inspection

Before performing addition, I loaded 125 into RAX and 8 into RBX.

| Register | Decimal | Hexadecimal |
|---|---:|---|
| RAX | 125 | 0x7D |
| RBX | 8 | 0x08 |

I checked the registers using:

`info registers rax rbx`

![Register Inspection](docs/screenshots/registers.png)

### Arithmetic Operations

The following instructions were used in the program:

| Instruction | Purpose |
|---|---|
| ADD | Adds two values |
| SUB | Subtracts one value from another |
| IMUL | Multiplies signed integers |
| DIV | Divides unsigned integers |
| XOR | Clears RDX before division |

Before division, I cleared RDX using XOR. After division, the quotient was stored in RAX and the remainder in RDX.

### Expected and Actual Results

| Operation | Calculation | Expected | Actual |
|---|---|---:|---:|
| Addition | 125 + 8 | 133 | 133 |
| Subtraction | 125 - 8 | 117 | 117 |
| Multiplication | 125 * 8 | 1000 | 1000 |
| Division | 125 / 8 | 15 | 15 |
| Remainder | 125 % 8 | 5 | 5 |
| Signed Addition | -37 + 8 | -29 | -29 |

I checked the final results using the following GDB command:

`x/6gd &add_result`

![Arithmetic Results](docs/screenshots/arithmetic-results.png)

The actual results matched the expected values.

## E. How to Assemble and Run it

1. Open SASM IDE.
2. Go to Settings.
3. Select NASM and x64 mode.
4. Open `src/setup.asm` to test the environment.
5. Build and run the setup program.
6. Open `src/numeric_inspector.asm`.
7. Build and run the main program.
8. Start debugging.
9. Use Step Over to execute the instructions.
10. Check the registers and memory values.

The program does not require keyboard input or console output. The results can be checked in the debugger.

## F. Reflection

This assignment helped me understand how assembly language works. I learned how to declare variables, move data between registers and memory, more about computer architecture and perform basic calculations using CPU instructions.

The most difficult part for me was working with the debugger and checking memory values. At first, it was difficult to understand where the GDB results appeared. After practicing, I understood how to inspect registers and memory. Compared to C++, assembly requires more attention to registers, data sizes, and individual instructions.




