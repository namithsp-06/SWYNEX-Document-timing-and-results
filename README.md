# Task 4: Document Timing and Results — Simulated Digital Controller

## Overview
This repository completes the final documentation phase of the Simulated Digital Controller project, recording waveform behavior, clock/reset timing assumptions, and cycle-by-cycle simulation results (`16/16 PASSED`) without physical signoff using synthetic practice data only [0.1.13, 0.1.15].

## Files and Original-to-Output Workflow
- `practice-data.csv` (original input, untouched): 16 synthetic vectors and 6 fields (`case_id`, `reset`, `enable`, `input_a`, `input_b`, `expected_output`) carried forward from Tasks 1–3 [0.1.10, 0.1.13].
- `data-dictionary.csv` (input schema): Documents each field name, example, and meaning/unit (`case_id` preserved as text; remaining signals are single-bit binary practice values in `{0, 1}`) [0.1.11, 0.1.13].
- `digital_controller.v` (RTL baseline from Task 2): Synthesizable clocked Verilog module implementing `output_y = (~reset) & enable & input_a & input_b` on `posedge clk` [0.1.13].
- `tb_digital_controller.v` (testbench baseline from Task 3): Self-checking Verilog testbench generating a `10 ns` clock and checking all 16 vectors (`T01`–`T16`) [0.1.13].
- `simulation-log.txt` (raw simulation output): Complete Icarus Verilog 12.0 simulation transcript confirming `16/16 PASSED, 0 FAILED` at `156000 ps` [0.1.8].
- `simulation-report.md` (main Task 4 deliverable): Structured report documenting clock/reset timing assumptions, operating waveform regions, cycle-by-cycle sample timestamps (`6 ns`–`156 ns`), and non-physical signoff scope [0.1.8, 0.1.15].
- `validation-template.csv` (validation evidence): Records 3 validation checks (normal input `T08` at `76 ns`, flagged missing input, and `reset=2` binary domain constraint violation) with expected results, observed results, pass/fail status, and evidence [0.1.8, 0.1.9].

## Timing Assumptions and Scope
- Clock period: `10 ns` (`5 ns` high / `5 ns` low) with outputs sampled `1 ns` after `posedge clk`.
- Synchronous control: Active-high `reset` clears `output_y <= 1'b0` on `posedge clk` (`T09`–`T16`), overriding `enable`; active-high `enable` asserts `output_y <= 1'b1` only on `T08` (`76 ns`).
- Non-physical signoff: Functional RTL simulation only; no gate-level netlist, `.sdf` delay annotation, clock-tree skew, or physical layout static timing analysis (STA) [0.1.8, 0.1.15].
- Data hygiene: Missing/empty CSV fields are flagged (`FLAG_MISSING_INPUT`) rather than silently replaced with `0`, and out-of-range values outside `{0, 1}` are flagged (`FLAG_INVALID_DOMAIN`) [0.1.8, 0.1.13].

## Tools and Reproduction Steps
- Tools used: Local project folder (`SWYNEX-Document-timing-and-results`), Notepad on Windows, and Icarus Verilog 12.0 on EDA Playground.
- Reproduction steps: Compile `digital_controller.v` and `tb_digital_controller.v` in Icarus Verilog 12.0, run to `$finish` (`156000 ps`), and cross-check `simulation-log.txt`, `simulation-report.md`, and `validation-template.csv` [0.1.8, 0.1.15].

## Limitations
- Covers ideal zero-delay functional RTL behavior across 16 synthetic single-bit vectors without post-synthesis timing closure, setup/hold slack analysis, or silicon signoff [0.1.8, 0.1.15].
