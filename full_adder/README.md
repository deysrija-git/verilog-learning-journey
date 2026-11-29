# Full Adder using Two Half Adders (Verilog)

## Overview
A Full Adder is a combinational logic circuit that adds three 1-bit binary inputs: A, B, and Cin (carry-in). It produces two outputs: Sum and Cout (carry-out).

This project implements a Full Adder using **two Half Adder modules and one OR gate**, using structural (gate/module-level) modelling in Verilog.

## Logic

The Boolean expressions are:

- **Sum** = A ⊕ B ⊕ Cin
- **Cout** = AB + (A ⊕ B)Cin

## Design Approach

1. The first Half Adder adds A and B, producing an intermediate sum (S1) and carry (C1).
2. The second Half Adder adds S1 and Cin, producing the final Sum and carry (C2).
3. The two carry outputs (C1 and C2) are combined using an OR gate to generate the final Cout.

## Files

| File | Description |
|---|---|
| `full_adder.v` | Full Adder design using two Half Adder instances |
| `full_adder_tb.v` | Testbench to verify all 8 input combinations |

## Truth Table

| A | B | Cin | Sum | Cout |
|---|---|---|---|---|
| 0 | 0 | 0 | 0 | 0 |
| 0 | 0 | 1 | 1 | 0 |
| 0 | 1 | 0 | 1 | 0 |
| 0 | 1 | 1 | 0 | 1 |
| 1 | 0 | 0 | 1 | 0 |
| 1 | 0 | 1 | 0 | 1 |
| 1 | 1 | 0 | 0 | 1 |
| 1 | 1 | 1 | 1 | 1 |

## Simulation

The design was simulated using **EDA Playground** with **Icarus Verilog**. All 8
