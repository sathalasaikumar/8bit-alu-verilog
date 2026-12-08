# 8-bit ALU in Verilog

![simulate](https://github.com/sathalasaikumar/8bit-alu-verilog/actions/workflows/sim.yml/badge.svg)

Live demo: Not applicable (simulation project)

A combinational 8-bit Arithmetic Logic Unit that performs addition, subtraction, AND, OR and XOR, with carry/borrow and zero flags. Simulated with open-source tools (Icarus Verilog + GTKWave).

## Architecture

All five operations are computed in parallel and `Sel` selects the result. `Zero` is derived from the selected result.

![ALU architecture](docs/architecture.png)

## Interface

![ALU interface](docs/interface.png)

| Signal | Dir | Width | Description |
|---|---|---|---|
| `A`, `B` | in | 8 | Operands |
| `Sel` | in | 3 | Operation select |
| `Result` | out | 8 | Operation result |
| `CarryOut` | out | 1 | Carry for ADD, borrow for SUB (`1` when `A < B`), `0` for logic ops |
| `Zero` | out | 1 | `1` when `Result == 0` |

## Operation table

| `Sel` | Operation |
|---|---|
| `000` | Addition `A + B` |
| `001` | Subtraction `A - B` |
| `010` | AND `A & B` |
| `011` | OR `A \| B` |
| `100` | XOR `A ^ B` |
| `101`-`111` | Undefined, output is `0` |

## Repository layout

```
rtl/alu.v          ALU design
tb/tb_alu.v        Self-checking testbench (10 test cases)
docs/              Architecture and interface diagrams, waveform
Makefile           make sim | make wave | make clean
```

## Tools

[Icarus Verilog](https://github.com/steveicarus/iverilog), [GTKWave](https://gtkwave.sourceforge.net/). Optional for FPGA: Yosys, nextpnr, openFPGALoader (e.g. Lattice iCE40 boards).

```bash
sudo apt install iverilog gtkwave
```

## Run the simulation

```bash
make sim     # compile and run, prints PASS/FAIL for each test
make wave    # open the waveform (alu.vcd) in GTKWave
```

Or without `make`:

```bash
iverilog -g2012 -o alu_tb rtl/alu.v tb/tb_alu.v
vvp alu_tb
gtkwave alu.vcd
```

## Test cases

| Case | A | B | Sel | Result | CarryOut | Zero |
|---|---|---|---|---|---|---|
| Add | 15 | 10 | 000 | 25 (`00011001`) | 0 | 0 |
| Subtract | 20 | 5 | 001 | 15 (`00001111`) | 0 | 0 |
| AND | `11001100` | `10101010` | 010 | `10001000` | 0 | 0 |
| OR | `11001100` | `10101010` | 011 | `11101110` | 0 | 0 |
| XOR | `11001100` | `10101010` | 100 | `01100110` | 0 | 0 |
| Zero flag | 0 | 0 | 000 | 0 | 0 | 1 |
| Add overflow | 255 | 1 | 000 | 0 | 1 | 1 |
| Subtract borrow | 5 | 20 | 001 | 241 | 1 | 0 |
| Subtract equal | 7 | 7 | 001 | 0 | 0 | 1 |
| Invalid `Sel` | - | - | 111 | 0 | 0 | 1 |

## Simulation waveform

![Simulation waveform](docs/waveform.png)

## Possible extensions

NOT, shift and rotate operations, signed overflow flag, FPGA implementation with Yosys + nextpnr.

## Author

Sathala Sai Kumar

Licensed under the MIT License.
