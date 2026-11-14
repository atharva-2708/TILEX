# TILEX

### INT8 Systolic Array Matrix Multiplication Accelerator

TILEX is a hardware accelerator project being developed in Verilog RTL, focused on low-precision matrix multiplication using a systolic array architecture.

The project explores the design of dedicated digital hardware for computationally intensive operations commonly used in machine learning, signal processing and other numerical applications.

## Architecture

The planned architecture consists of interconnected Processing Elements (PEs), each containing a Multiply-Accumulate (MAC) unit and data-forwarding registers.

**Design specifications:**

- Signed INT8 input operands
- Signed INT16 multiplication results
- Signed INT32 accumulation
- Systolic array architecture
- Initial 2×2 array, with a planned 4×4 implementation
- Standalone accelerator architecture

## Current Progress

### Completed

- [x] Signed INT8 multiplier in Verilog RTL
- [x] Multiplier testbench and simulation using Icarus Verilog
- [x] 32-bit MAC unit with synchronous reset and enable control
- [x] MAC testbench with signed arithmetic, accumulation, reset and hold verification

### In Progress

- [ ] Processing Element (PE)
- [ ] PE testbench and verification

### Planned

- [ ] 2×2 systolic array
- [ ] Operand alignment and dataflow control
- [ ] 4×4 systolic array
- [ ] Input scratchpad and output buffer
- [ ] Controller and FSM
- [ ] Performance counters
- [ ] Synthesis and resource analysis
- [ ] FPGA implementation and hardware validation

## Tools and Technologies

- Verilog HDL
- Icarus Verilog – RTL simulation
- GTKWave – waveform analysis
- Yosys – planned synthesis
- FPGA development tools – to be selected

## Repository Structure

```text
rtl/       - Verilog RTL modules
tb/        - Unit and integration testbenches
docs/      - Architecture notes and documentation
```

## Project Status

TILEX is currently in its initial RTL development stage. The multiplier and MAC modules have been implemented and simulated. Development is progressing towards the Processing Element and systolic array integration.

This repository will track the design, implementation, verification and eventual FPGA deployment of TILEX.
