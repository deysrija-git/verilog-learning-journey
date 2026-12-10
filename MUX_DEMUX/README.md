# Multiplexer and Demultiplexer using Verilog HDL

Implemented and simulated a **4:1 Multiplexer** and a **1:4 Demultiplexer** using Verilog HDL.

## 1. 4:1 Multiplexer (MUX)

- **Inputs:** 4-bit data input
- **Select Lines:** 2
- **Output:** 1-bit
- **Implementation:** Combinational logic using `always @(*)` and `case`.

### RTL Schematic
![MUX Schematic](mux_4_1_schematic.png)

### Simulation Waveform
![MUX Waveform](4_1mux_waveform.png)

## 2. 1:4 Demultiplexer (DEMUX)

- **Input:** 1-bit data input
- **Select Lines:** 2
- **Outputs:** 4-bit
- **Implementation:** Combinational logic using `always @(*)` and `case`.

### RTL Schematic
![DEMUX Schematic](demux_1_4_schematic.png)

### Simulation Waveform
![DEMUX Waveform](demux_1_4_waveform.png)

## Tools Used
- Verilog HDL
- AMD Xilinx Vivado
- XSim Simulator

## Concepts Practiced
- Multiplexer and Demultiplexer design
- Combinational logic
- `case` statements
- Testbench development
- `for` loops and concatenation
- Functional simulation
## Tools Used
- Verilog HDL
- AMD Xilinx Vivado
  
