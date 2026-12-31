
# Mini AI Matrix Multiplication Accelerator

**Project 01 | Electrical Engineering Portfolio**

## 1. Project Overview

This project implements a hardware-based 2×2 matrix multiplication accelerator using Verilog HDL and the iCEBreaker FPGA development board.

The accelerator uses four parallel multiply-and-accumulate (MAC) units to perform matrix multiplication, demonstrating a fundamental computational operation used in artificial intelligence, machine learning, neural networks, and digital signal processing hardware.

The project covers the digital hardware development process from RTL design and functional simulation to synthesis, FPGA programming, and physical hardware verification.

## 2. Project Objectives

- Design a digital multiply-and-accumulate unit using Verilog HDL.
- Implement a parallel matrix multiplication architecture.
- Develop a finite state machine for computation control.
- Verify RTL functionality using simulation and testbenches.
- Synthesize and implement the design on an FPGA.
- Integrate physical input switches and a seven-segment display.
- Compare physical hardware results against simulated results.

## 3. Hardware and Software

### Hardware

| Component | Purpose |
|---|---|
| iCEBreaker FPGA v1.1b | Digital hardware implementation |
| Lattice iCE40UP5K FPGA | Programmable logic device |
| 8-bit DIP Switch PMOD | Matrix input and output selection |
| Seven-Segment Display PMOD | Hexadecimal result display |
| USB Cable | FPGA programming and power |
| Onboard LED | Result-ready indicator |

### Software

- Visual Studio Code
- Verilog HDL
- OSS CAD Suite
- Icarus Verilog
- GTKWave
- Yosys
- nextpnr-ice40
- IceStorm / icepack
- iceprog

## 4. System Architecture

The accelerator consists of the following functional blocks:

1. DIP switch input interface
2. Input synchronization and debouncing
3. Matrix input registers
4. Finite state machine controller
5. Four parallel MAC units
6. Output result registers
7. Output selection logic
8. Seven-segment display controller

### Data Flow

```text
8-bit DIP Switch PMOD
          |
          v
Input Synchronization and Debouncing
          |
          v
Matrix Input Registers
          |
          v
Finite State Machine Controller
          |
          v
+-------+-------+-------+-------+
| MAC 0 | MAC 1 | MAC 2 | MAC 3 |
+-------+-------+-------+-------+
          |
          v
Matrix Result Registers
          |
          v
Output Selection Logic
          |
          v
Seven-Segment Display
```

## 5. RTL Design

### Multiply-and-Accumulate Unit

Each MAC unit performs multiplication followed by accumulation.

```text
Accumulator = Accumulator + (A × B)
```

Design specifications:

- Unsigned 4-bit input operands
- 8-bit multiplication product
- 9-bit accumulator
- Synchronous reset
- Enable-controlled accumulation

Four MAC units operate in parallel to calculate the four elements of the output matrix.

### Matrix Multiplication Controller

The matrix multiplier uses a finite state machine to control the computation process.

Controller states:

- IDLE
- CLEAR
- STEP1
- STEP2
- FINISH

The controller clears the accumulators, performs two accumulation steps, and signals completion when the results are available.

### Top-Level Integration

The top-level accelerator integrates the matrix multiplication engine with physical FPGA peripherals.

Features include:

- Eight programmable matrix input values
- Synchronized and debounced switch inputs
- Rising-edge-triggered input loading
- Automatic matrix computation
- Result-ready LED indication
- Selectable matrix output elements
- Hexadecimal result display
- Upper-bit selection for 9-bit results

## 6. Matrix Multiplication

The accelerator was tested using the following input matrices:

```text
    [ 1  2 ]        [ 5  6 ]
A = [      ]    B = [      ]
    [ 3  4 ]        [ 7  8 ]
```

The expected output matrix is:

```text
C00 = (1 × 5) + (2 × 7) = 19
C01 = (1 × 6) + (2 × 8) = 22
C10 = (3 × 5) + (4 × 7) = 43
C11 = (3 × 6) + (4 × 8) = 50
```

```text
        [ 19  22 ]
A × B = [        ]
        [ 43  50 ]
```

## 7. Simulation and Verification

Functional verification was performed using Verilog testbenches and waveform analysis.

### MAC Unit Verification

- Total test cases: 8
- Passed test cases: 8
- Failed test cases: 0
- Pass rate: 100%

### Integrated Accelerator Verification

The integrated accelerator was simulated using the specified 2×2 input matrices.

All four calculated output values matched the expected matrix multiplication results.

Simulation documentation includes testbench results and waveform captures.

## 8. FPGA Synthesis and Implementation

The RTL design was synthesized and implemented using the open-source FPGA development toolchain.

| Implementation Stage | Result |
|---|---|
| Yosys synthesis | Passed |
| Synthesis design checks | 0 reported problems |
| Synthesized LUT4 cells | 312 |
| nextpnr placement and routing | Passed |
| Bitstream generation | Passed |
| FPGA programming | Passed |
| Programming verification | Passed |

The generated bitstream was successfully programmed onto the iCEBreaker FPGA.

## 9. Physical Hardware Verification

The accelerator was tested on real FPGA hardware using the DIP switch PMOD and seven-segment display PMOD.

All eight matrix input values were entered manually through the DIP switches.

The four output elements were individually selected and compared against the expected simulation results.

| Output | Expected Decimal | Expected Hex | Hardware Result | Status |
|---|---:|---|---|---|
| C00 | 19 | 13 | 13 | PASS |
| C01 | 22 | 16 | 16 | PASS |
| C10 | 43 | 2B | 2B | PASS |
| C11 | 50 | 32 | 32 | PASS |

**Physical verification: 4/4 output checks passed for the demonstrated matrix test.**

The physical FPGA results matched the expected mathematical and simulation results.

## 10. Hardware Demonstration

### Complete Hardware Setup

![Complete FPGA Hardware Setup](documentation/09_Complete_Hardware_Setup.jpg)

### Verified Hardware Outputs

| C00 — 13 | C01 — 16 |
|---|---|
| ![C00 Result](documentation/10_Hardware_Results_C00.jpg) | ![C01 Result](documentation/11_Hardware_Results_C01.jpg) |

| C10 — 2B | C11 — 32 |
|---|---|
| ![C10 Result](documentation/12_Hardware_Results_C10.jpg) | ![C11 Result](documentation/13_Hardware_Results_C11.jpg) |

A hardware demonstration video is included in the documentation folder.

### Hardware Demonstration Videos

The following videos demonstrate the physical operation
of the FPGA-based matrix multiplication accelerator,
including real-time result selection using DIP switches
and hexadecimal output on the seven-segment display.

### C00 Result — 0x13 (19)
https://github.com/user-attachments/assets/20f792b5-3cfd-4755-ab93-5c8c8c9799ea

### C01 Selection — 0x16 (22)

https://github.com/user-attachments/assets/2af92b4c-f219-4bfa-b985-e0711cfd942e

### C10 Selection — 0x2B (43)

https://github.com/user-attachments/assets/e05a561e-49ce-47e9-b00e-1766b4b62e93

### C11 Selection — 0x32 (50)

https://github.com/user-attachments/assets/02b78a94-c270-483c-9e76-a2ec70bc652d

### Return to C00 — 0x32 → 0x13

https://github.com/user-attachments/assets/c45b3fa6-a3f3-4a1e-a4f4-e26d13b073d6

| Demonstration | Hex Output | Decimal Result | Video |
|---|---|---|---|
| C00 Result | 13 | 19 | [Watch Video](documentation/14_FPGA_Hardware_Demonstration/C00_Demo.mp4) |
| C01 Selection | 13 → 16 | 22 | [Watch Video](documentation/14_FPGA_Hardware_Demonstration/C01_Demo.mp4) |
| C10 Selection | 13 → 2B | 43 | [Watch Video](documentation/14_FPGA_Hardware_Demonstration/C10_Demo.mp4) |
| C11 Selection | 13 → 32 | 50 | [Watch Video](documentation/14_FPGA_Hardware_Demonstration/C11_Demo.mp4) |
| Return to C00 | 32 → 13 | 19 | [Watch Video](documentation/14_FPGA_Hardware_Demonstration/Return_to_C00_Demo.mp4) |

All four matrix multiplication results were successfully
verified on physical FPGA hardware and matched the
expected simulation results.

## 11. DIP Switch Interface

### Matrix Input Mode

| Switches | Function |
|---|---|
| 1–4 | 4-bit unsigned input value |
| 5–7 | Matrix element address |
| 8 | Load input value |

### Matrix Element Addressing

| Address | Matrix Element |
|---|---|
| 000 | A00 |
| 001 | A01 |
| 010 | A10 |
| 011 | A11 |
| 100 | B00 |
| 101 | B01 |
| 110 | B10 |
| 111 | B11 |

### Output Display Selection

Keep switch 8 OFF and switch 7 OFF to display the lower eight result bits.

| Switch 5 | Switch 6 | Selected Output |
|---|---|---|
| OFF | OFF | C00 |
| ON | OFF | C01 |
| OFF | ON | C10 |
| ON | ON | C11 |

Switch 7 selects the upper result bit when enabled.

## 12. Project Structure

```text
Project_01_AI_Hardware_Accelerator/
|
+-- rtl/
|   +-- mac_unit.v
|   +-- matrix_multiplier.v
|   +-- accelerator_top.v
|   +-- seven_segment.v
|
+-- simulation/
|   +-- Verilog testbenches
|
+-- documentation/
|   +-- Simulation waveforms
|   +-- Verification results
|   +-- Synthesis results
|   +-- Hardware photographs
|   +-- Hardware demonstration video
|
+-- README.md
```

## 13. Engineering Skills Demonstrated

- Digital logic design
- Verilog HDL and RTL development
- FPGA hardware implementation
- Parallel computing architecture
- Multiply-and-accumulate datapath design
- Finite state machine development
- Functional simulation and verification
- Waveform analysis
- FPGA synthesis and placement and routing
- Hardware-software integration
- Digital input synchronization and debouncing
- Hardware debugging and validation
- Technical documentation

## 14. Relevance to AI Hardware

Matrix multiplication is a fundamental operation in neural network inference, deep learning, and AI acceleration.

This project demonstrates a small-scale implementation of parallel arithmetic hardware using dedicated MAC units.

The architecture introduces foundational concepts relevant to:

- AI hardware accelerators
- Neural processing units
- FPGA-based computing
- Digital ASIC design
- Computer hardware architecture
- High-performance digital datapaths

## 15. Future Improvements

Potential extensions include:

- Larger matrix dimensions
- Higher-precision arithmetic
- Signed and fixed-point arithmetic
- Pipelined MAC architectures
- Systolic array architectures
- On-chip memory integration
- UART or SPI communication
- Latency and throughput benchmarking
- Expanded edge-case verification
- ASIC synthesis and physical design

## 16. Conclusion

The Mini AI Matrix Multiplication Accelerator was successfully designed, simulated, synthesized, programmed, and tested on real FPGA hardware.

All eight MAC simulation tests and all four physical output checks for the demonstrated matrix multiplication test passed.

This project provides practical experience in digital hardware design and verification while establishing a foundation for more advanced AI hardware, semiconductor, and computer architecture projects.

## Author

Ryan Roque

Electrical Engineering Student  
Arizona State University

Career Interests: AI Hardware Engineering, Semiconductor Design, FPGA Development, ASIC Design, and Computer Hardware Architecture.
