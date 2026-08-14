# 8-Bit ALU Using Verilog HDL

## 1. Project Title

8-Bit Arithmetic Logic Unit (ALU) Design and Simulation Using Verilog HDL

## 2. Introduction

An Arithmetic Logic Unit (ALU) is a digital circuit that performs
arithmetic and logical operations on binary data.

In this project, an 8-bit ALU is designed using Verilog HDL.

The ALU accepts two 8-bit inputs A and B and performs different
operations based on a 3-bit select signal.

## 3. Objective

The objectives of this project are:

- To design an 8-bit ALU using Verilog HDL.
- To perform arithmetic operations.
- To perform logical operations.
- To understand combinational circuit design.
- To create a Verilog testbench.
- To simulate and verify the ALU.

## 4. ALU Specifications

| Parameter | Value |
|-----------|-------|
| Data Width | 8 bits |
| Select Width | 3 bits |
| Number of Operations | 8 |
| Design Type | Combinational Logic |

## 5. Inputs

| Input | Width | Description |
|-------|-------|-------------|
| A | 8 bits | First input |
| B | 8 bits | Second input |
| sel | 3 bits | Operation selection |

## 6. Outputs

| Output | Width | Description |
|--------|-------|-------------|
| result | 8 bits | ALU operation result |
| carry | 1 bit | Carry/borrow indication |

## 7. Operation Table

| sel | Operation | Description |
|-----|-----------|-------------|
| 000 | A + B | Addition |
| 001 | A - B | Subtraction |
| 010 | A & B | AND |
| 011 | A \| B | OR |
| 100 | A ^ B | XOR |
| 101 | ~A | NOT A |
| 110 | A + 1 | Increment A |
| 111 | A - 1 | Decrement A |

## 8. Block Diagram

             +----------------+
       A --->|                |
       B --->|     8-BIT      |----> RESULT
             |      ALU       |
     SEL --->|                |
             +-------+--------+
                     |
                     +-------> CARRY

## 9. Working Principle

The 3-bit select input determines which operation is performed.

For example:

    A = 25
    B = 10
    sel = 000

The ALU performs:

    25 + 10 = 35

Therefore:

    result = 35

For logical operations, the ALU performs bit-by-bit operations.

## 10. Applications

ALUs are used in:

- Microprocessors
- Microcontrollers
- CPUs
- Digital signal processors
- FPGA systems
- Embedded systems
- Computers

## 11. Advantages

- Performs multiple operations in a single circuit.
- Easy to modify.
- Supports arithmetic and logical operations.
- Useful for processor design.
- Simple combinational implementation.

## 12. Project Structure

8-bit-ALU-Verilog/
│
├── README.md
│
├── src/
│   └── alu_8bit.v
│
└── testbench/
    └── tb_alu_8bit.v

## 13. Tools Required

The project can be simulated using:

- Icarus Verilog
- GTKWave
- ModelSim
- Vivado

## 14. Simulation

### Compile

    iverilog -o alu_sim src/alu_8bit.v testbench/tb_alu_8bit.v

### Run

    vvp alu_sim

### Open waveform

    gtkwave alu.vcd

## 15. Expected Output

Example:

    A = 25
    B = 10

Addition:

    25 + 10 = 35

Subtraction:

    25 - 10 = 15

AND:

    25 & 10 = 8

OR:

    25 | 10 = 27

XOR:

    25 ^ 10 = 19

NOT:

    ~25 = 230

Increment:

    25 + 1 = 26

Decrement:

    25 - 1 = 24

## 16. Conclusion

An 8-bit ALU was successfully designed using Verilog HDL.

The ALU performs eight arithmetic and logical operations based on a
3-bit select input.

The testbench verifies all operations and simulation confirms the
correct operation of the ALU.

## 17. Author

Project: 8-Bit ALU Using Verilog HDL

Language: Verilog HDL

Design Type: Combinational Logic

Simulation: Icarus Verilog and GTKWave