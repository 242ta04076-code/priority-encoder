# 8-to-3 Priority Encoder using Verilog HDL

## 📌 Project Overview

This project implements an **8-to-3 Priority Encoder** using Verilog HDL.

A priority encoder converts multiple input signals into a binary output representing the highest-priority active input.

In this design:

- 8 input lines: D7 to D0
- 3-bit binary output
- D7 has the highest priority
- D0 has the lowest priority
- Valid output indicates whether any input is active

---

## Block Diagram

```text
D7 ─────────┐
D6 ─────────┤
D5 ─────────┤
D4 ─────────┤
D3 ─────────┤
D2 ─────────┤──► 8-to-3 ───► Y[2:0]
D1 ─────────┤   Priority
D0 ─────────┘   Encoder
                    │
                    └──────► Valid
```

---

## Inputs

| Signal | Width | Description |
|---|---:|---|
| D | 8-bit | Priority encoder input |

## Outputs

| Signal | Width | Description |
|---|---:|---|
| Y | 3-bit | Encoded output |
| Valid | 1-bit | Indicates an active input |

---

## Priority Order

```text
D7 > D6 > D5 > D4 > D3 > D2 > D1 > D0
```

D7 has the highest priority.

---

## Truth Table

| Active Input | Y[2:0] | Valid |
|---|---|---|
| D7 | 111 | 1 |
| D6 | 110 | 1 |
| D5 | 101 | 1 |
| D4 | 100 | 1 |
| D3 | 011 | 1 |
| D2 | 010 | 1 |
| D1 | 001 | 1 |
| D0 | 000 | 1 |
| None | 000 | 0 |

### Example

If:

```text
D = 00101010
```

Both D5, D3 and D1 are active.

Because D5 has the highest priority:

```text
Y = 101
Valid = 1
```

---

## Features

- 8-to-3 Priority Encoder
- D7 highest priority
- D0 lowest priority
- Combinational logic
- Valid output
- Complete Verilog testbench
- Simulation waveform generation
- FPGA compatible

---

## Project Files

- `priority_encoder.v` - Main Verilog design
- `priority_encoder_tb.v` - Testbench
- `waveform.vcd` - Simulation waveform
- `simulation.png` - Waveform screenshot

---

## Software Used

- Verilog HDL
- ModelSim
- Vivado Simulator
- Icarus Verilog
- GTKWave

---

## Author

Harshitha Gangireddy