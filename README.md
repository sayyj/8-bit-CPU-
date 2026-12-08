# 8-bit CPU

A simple 8-bit CPU designed in Verilog and verified with testbenches.

## Modules
- `pc.v`: program counter
- `inst_reg.v`: instruction register
- `accumulator.v`: accumulator
- `mem.v`: memory
- `cpu.v`: top-level module connecting everything

## Testbenches
Each module has its own testbench (`*_tb.v`), and `cpu_tb.v` tests the whole CPU.

## How to run
The simulation writes `dump.vcd`, which you can open in GTKWave to see the waveforms.
