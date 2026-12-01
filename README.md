# Verilog Digital Pattern Detection System

A synchronous digital system implemented using Verilog HDL to generate pseudo-random binary data, convert it into a serial bitstream, and detect the binary sequence `1010` using a Mealy Finite State Machine (FSM).

---

## Overview

The system generates a pseudo-random parallel data word using a PRNG, transfers the data through a Parallel-In Serial-Out (PISO) shift register, and monitors the resulting serial bitstream for the predefined pattern `1010`.

A Mealy FSM processes the incoming serial data and asserts its output `Y` when the target pattern is detected.

| Specification | Description |
|---|---|
| Target Pattern | `1010` |
| FSM Type | Mealy FSM |
| Number of States | 4 |
| Design Language | Verilog HDL |
| Design Approach | Synchronous Digital Design |

---

## System Architecture

The system consists of three main functional blocks supported by clock and control logic.

```mermaid
flowchart LR
    CLK([Input Clock]) --> CD[Clock Divider and Control Logic]

    PRNG[PRNG<br/>Pseudo-Random Number Generator]
    PISO[PISO<br/>Shift Register]
    FSM[Mealy FSM<br/>Pattern Detector]

    PRNG -->|4-bit Parallel Data| PISO
    PISO -->|Serial Data X| FSM
    FSM -->|Detection Output Y| OUT([Pattern Detected])

    CD -.->|Clock and Control| PRNG
    CD -.->|Clock, LOAD and SHIFT| PISO
    CD -.->|Clock| FSM
```

---

## Functional Blocks

| Block | Function |
|---|---|
| PRNG | Generates pseudo-random binary data. |
| PISO Shift Register | Converts parallel data into a serial bitstream. |
| Mealy FSM Detector | Detects the binary sequence `1010` in the incoming serial data. |
| Clock Divider and Control Logic | Provides the required clock and control signals. |
| Top-Level Module | Integrates the individual functional blocks. |

---

## FSM Design

The pattern detector uses a four-state Mealy Finite State Machine with two state bits, `Q1` and `Q0`.

### State Encoding

| State | Q1 Q0 | Description |
|---|---|---|
| S0 | 00 | Initial state / No matching bits |
| S1 | 01 | Detected `1` |
| S2 | 10 | Detected `10` |
| S3 | 11 | Detected `101` |

### State Transition Table

| Present State | Q1 Q0 | Input (X) | Next State | Q1+ Q0+ | Output (Y) |
|---|---|---|---|---|---|
| S0 | 00 | 0 | S0 | 00 | 0 |
| S0 | 00 | 1 | S1 | 01 | 0 |
| S1 | 01 | 0 | S2 | 10 | 0 |
| S1 | 01 | 1 | S1 | 01 | 0 |
| S2 | 10 | 0 | S0 | 00 | 0 |
| S2 | 10 | 1 | S3 | 11 | 0 |
| S3 | 11 | 0 | S0 | 00 | 1 |
| S3 | 11 | 1 | S1 | 01 | 0 |

The output `Y` becomes HIGH when the FSM is in state S3 and receives an input `0`, completing the sequence `1010`.

### State Diagram

![FSM State Diagram](docs/fsm_state_diagram.png)

---

## Circuit Schematics

### 1. Pseudo-Random Number Generator (PRNG)

The PRNG circuit generates the parallel binary data supplied to the PISO shift register.

![PRNG Schematic](docs/prng_schematic.png)

### 2. Parallel-In Serial-Out (PISO) Shift Register

The PISO circuit loads the parallel data and shifts it out serially for pattern detection.

![PISO Schematic](docs/piso_schematic.png)

---

## Project Directory Structure

```text
.
├── rtl/                # Verilog source files
├── testbench/          # Simulation testbenches
├── simulation/         # Simulation outputs and waveforms
├── docs/               # Circuit diagrams and documentation
└── README.md
```

---

## Tools and Technologies

| Category | Tool |
|---|---|
| Hardware Description Language | Verilog HDL |
| Simulation | Icarus Verilog |
| Waveform Visualization | GTKWave |
| Version Control | Git and GitHub |
| Circuit Design | TODO: add the software used for schematics |

---

## Simulation and Verification

Individual modules are tested using Verilog testbenches to verify their functionality before integration into the complete system.

Simulation is performed using Icarus Verilog.

Example compilation and simulation commands:

```bash
iverilog -o simulation/testbench.out <source_files> <testbench_file>
vvp simulation/testbench.out
```

Waveform files (`.vcd`) can be generated from testbenches and inspected using GTKWave.

---

## Project Status

This project is currently under development. Individual functional blocks are being implemented and verified before complete system integration.

---

## License

This project is licensed under the **MIT License**. See the [LICENSE](LICENSE) file for details.
