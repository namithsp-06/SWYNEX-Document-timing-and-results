# Simulation Report — Simulated Digital Controller (Task 4)

## 1. Executive Summary
- **Project:** Simulated Digital Controller (VLSI Design Internship — Task 4: Document timing and results)
- **Simulation Tool:** Icarus Verilog 12.0 (EDA Playground)
- **Overall Result:** `16/16 PASSED, 0 FAILED` across all synthetic vectors (`T01`–`T16`) from `practice-data.csv`
- **Signoff Scope:** Functional RTL cycle-accurate timing verification **without physical signoff** (no post-synthesis gate netlist, standard delay format `.sdf` timing files, static timing analysis setup/hold closure, or silicon tapeout signoff)

## 2. Clock, Reset, and Timing Assumptions
- **Clock (`clk`):** `10 ns` clock period (`100 MHz` equivalent; `5 ns` high / `5 ns` low via `always #5 clk = ~clk;`)
- **Reset (`reset`):** Synchronous active-high reset sampled on `posedge clk`; drives `output_y <= 1'b0` in 1 clock cycle regardless of `enable`, `input_a`, or `input_b` (`T09`–`T16`)
- **Enable (`enable`):** Synchronous active-high enable sampled on `posedge clk`; when `reset = 0` and `enable = 1`, evaluates `output_y <= input_a & input_b` (`T01`–`T08`)
- **Sampling Window:** Testbench drives stimulus before the rising edge and checks `output_y` at `posedge clk + 1 ns` (`156,000 ps` total simulation runtime to `$finish`)
- **Ideal RTL Assumption:** Zero clock skew, zero combinational propagation delay (`0 ps` gate delay), and ideal setup/hold margins assumed for functional RTL simulation

## 3. Waveform Behavior Across Operating Regions
- **Region A — Disabled (`T01`–`T04`, `0 ns–40 ns`, `reset=0, enable=0`):** `output_y` remains `0` on every rising clock edge regardless of `input_a` and `input_b` transitions.
- **Region B — Enabled, Incomplete Inputs (`T05`–`T07`, `40 ns–70 ns`, `reset=0, enable=1`):** `output_y` remains `0` because at least one data input (`input_a` or `input_b`) is `0`.
- **Region C — Active High Assertion (`T08`, `70 ns–80 ns`, `reset=0, enable=1, input_a=1, input_b=1`):** `output_y` transitions from `0` to `1` immediately after the `75 ns` rising clock edge (`checked at 76 ns`) and stays `1` for the full `10 ns` cycle.
- **Region D — Synchronous Reset Override (`T09`–`T16`, `80 ns–160 ns`, `reset=1`):** On the `85 ns` rising clock edge (`T09`), `reset=1` immediately clears `output_y` back to `0` and holds it at `0` through `T16` (`156 ns`).

## 4. Cycle-by-Cycle Simulation Results (`T01`–`T16`)
| Case ID | Sample Time | `reset` | `enable` | `input_a` | `input_b` | Expected `output_y` | Observed `output_y` | Status |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| T01 | 6 ns | 0 | 0 | 0 | 0 | 0 | 0 | PASS |
| T02 | 16 ns | 0 | 0 | 0 | 1 | 0 | 0 | PASS |
| T03 | 26 ns | 0 | 0 | 1 | 0 | 0 | 0 | PASS |
| T04 | 36 ns | 0 | 0 | 1 | 1 | 0 | 0 | PASS |
| T05 | 46 ns | 0 | 1 | 0 | 0 | 0 | 0 | PASS |
| T06 | 56 ns | 0 | 1 | 0 | 1 | 0 | 0 | PASS |
| T07 | 66 ns | 0 | 1 | 1 | 0 | 0 | 0 | PASS |
| **T08** | **76 ns** | **0** | **1** | **1** | **1** | **1** | **1** | **PASS** |
| T09 | 86 ns | 1 | 0 | 0 | 0 | 0 | 0 | PASS |
| T10 | 96 ns | 1 | 0 | 0 | 1 | 0 | 0 | PASS |
| T11 | 106 ns | 1 | 0 | 1 | 0 | 0 | 0 | PASS |
| T12 | 116 ns | 1 | 0 | 1 | 1 | 0 | 0 | PASS |
| T13 | 126 ns | 1 | 1 | 0 | 0 | 0 | 0 | PASS |
| T14 | 136 ns | 1 | 1 | 0 | 1 | 0 | 0 | PASS |
| T15 | 146 ns | 1 | 1 | 1 | 0 | 0 | 0 | PASS |
| T16 | 156 ns | 1 | 1 | 1 | 1 | 0 | 0 | PASS |

## 5. Limitations & Non-Physical Scope
- Functional RTL verification only; does not model physical standard-cell delays, interconnect parasitics, clock-tree skew, power consumption, or post-layout static timing analysis (STA).
