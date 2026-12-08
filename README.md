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

    iverilog -o cpu_sim cpu.v pc.v inst_reg.v accumulator.v mem.v cpu_tb.v
    vvp cpu_sim

The simulation writes `dump.vcd`, which you can open in GTKWave to see the waveforms.

## Simulation waveform

![CPU waveform](images/cpu_waveform.png)
