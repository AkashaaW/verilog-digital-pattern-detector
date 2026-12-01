# Verilog Digital Pattern Detection System

A synchronous digital system written in Verilog that generates pseudo-random binary data, serialises it, and detects the pattern `1010` using a Mealy finite state machine.

> Digital Systems Design project, Computer Systems Engineering.

---

## Overview

The system produces a pseudo-random parallel word, converts it to a serial bitstream, and monitors that stream for the binary sequence `1010`. A Mealy FSM asserts its output `Y` when the pattern is detected.

| Item | Description |
|---|---|
| Target pattern | `1010` |
| FSM type | Mealy, 4 states |
| Design style | Synchronous, single clock domain after clock division |
| Language | Verilog HDL |

---

## System Architecture

```mermaid
flowchart LR
    CLK([clk_in]) --> CD[Clock Divider & Control Logic]
    CD -- clk / load --> PRNG
    CD -- clk / load --> PISO
    CD -- clk --> FSM
    PRNG[PRNG<br/>Pseudo-Random Generator] -- parallel data --> PISO[PISO<br/>Shift Register]
    PISO -- serial bit X --> FSM[Mealy FSM<br/>Pattern Detector]
    FSM --> Y([Y: pattern detected])
```

<!-- TODO: align signal names in the diagram with the actual port names in the RTL. -->

---

## Functional Blocks

| Block | Module | File | Function |
|---|---|---|---|
| PRNG | `TODO` | `TODO` | Generates pseudo-random binary data |
| PISO Shift Register | `TODO` | `TODO` | Loads parallel PRNG data and shifts it out serially |
| Mealy FSM Detector | `TODO` | `TODO` | Detects `1010` in the serial stream |
| Clock Divider & Control | `TODO` | `TODO` | Generates the clock and control signals (e.g. load/shift) |
| Top Level | `TODO` | `TODO` | Integrates all blocks |

<!-- TODO: fill in real module names, file names, widths, and PRNG type (e.g. LFSR) from the source. -->

---

## FSM Design

### State Encoding

| State | Q1 Q0 |
|---|---|
| S0 | 00 |
| S1 | 01 |
| S2 | 10 |
| S3 | 11 |

### State Transition Table

| Present State | Q1 Q0 | X | Next State | Q1+ Q0+ | Y |
|---|---|---|---|---|---|
| S0 | 00 | 0 | S0 | 00 | 0 |
| S0 | 00 | 1 | S1 | 01 | 0 |
| S1 | 01 | 0 | S2 | 10 | 0 |
| S1 | 01 | 1 | S1 | 01 | 0 |
| S2 | 10 | 0 | S0 | 00 | 0 |
| S2 | 10 | 1 | S3 | 11 | 0 |
| S3 | 11 | 0 | S0 | 00 | 1 |
| S3 | 11 | 1 | S1 | 01 | 0 |

### State Diagram

[View FSM state diagram](docs/fsm_state_diagram.png)

<!-- TODO: add docs/fsm_state_diagram.png (placeholder, not yet added). -->

---

## Circuit Schematics

### PRNG

![PRNG schematic](docs/prng_schematic.png)

<!-- TODO: placeholder, diagram not yet added. -->

### PISO Shift Register

![PISO schematic](docs/piso_schematic.png)

<!-- TODO: placeholder, diagram not yet added. -->

---

## Project Directory Structure

```text
.
├── src/            # TODO: Verilog source files
├── tb/             # TODO: Testbenches
├── docs/           # Diagrams and documentation
└── README.md
```

<!-- TODO: replace with the actual tree of the repository. -->

---

## Tools and Technologies

| Category | Tool |
|---|---|
| HDL | Verilog |
| Simulation | `TODO` (e.g. Icarus Verilog, ModelSim, Vivado) |
| Waveform Viewer | `TODO` (e.g. GTKWave) |
| Schematics / Diagrams | `TODO` |

---

## Simulation and Verification

<!-- TODO: describe the testbenches that actually exist and how to run them. -->

```bash
# TODO: replace with the real simulation commands, e.g.
# iverilog -o sim tb/<testbench>.v src/*.v
# vvp sim
```

| Block | Testbench | Status |
|---|---|---|
| PRNG | `TODO` | `TODO` |
| PISO | `TODO` | `TODO` |
| FSM | `TODO` | `TODO` |
| Top Level | `TODO` | `TODO` |

Waveform screenshots: _placeholder, not yet added._

---

## Project Status

| Component | Status |
|---|---|
| PRNG | `TODO` |
| PISO Shift Register | `TODO` |
| Mealy FSM Detector | `TODO` |
| Clock Divider & Control | `TODO` |
| Top-Level Integration | `TODO` |
| Hardware / FPGA Implementation | Planned / Not started `TODO: confirm` |

---

## License

`TODO`: specify a license (e.g. MIT) and add a `LICENSE` file.
