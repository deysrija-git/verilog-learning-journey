# 4:1 Multiplexer using Verilog

## Overview
Designed and simulated a 4:1 Multiplexer using Verilog HDL.

- **Inputs:** 4-bit data input (`i[3:0]`)
- **Select Lines:** 2-bit (`sel[1:0]`)
- **Output:** 1-bit (`y`)
- **Design:** Combinational logic using `always @(*)` and `case`.

## RTL Schematic
![RTL Schematic](mux_4_1_schematic.png)

## Testbench
Used two nested `for` loops to generate all 64 possible input combinations (16 data combinations × 4 select combinations).

## Simulation Waveform
![Simulation Waveform](4_1mux_waveform.png)

## Tools Used
- Verilog HDL
- AMD Xilinx Vivado
  
