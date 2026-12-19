# Traffic Light Controller using Verilog HDL

## Project Overview
This project implements a Traffic Light Controller using Verilog HDL. It demonstrates the design of a digital sequential circuit that controls traffic light signals through a predefined sequence.

## Features
- Traffic light signal control using Verilog HDL
- Sequential state transitions
- Testbench-based simulation and verification

## Project Files

| File | Description |
|---|---|
| `traffic_light.v` | Verilog implementation of the traffic light controller |
| `tb_traffic_light.v` | Testbench used to simulate and verify the design |

## Tools Used
- Verilog HDL
- Icarus Verilog
- GTKWave
- Ubuntu on WSL

## How to Run

### 1. Compile the Verilog files
```bash
iverilog -o traffic_sim traffic_light.v tb_traffic_light.v
```

### 2. Run the simulation
```bash
vvp traffic_sim
```

### 3. View the waveform
```bash
gtkwave traffic_light.vcd
```

## Simulation Results
The testbench is used to verify the traffic light controller's operation. The generated waveform can be viewed using GTKWave to observe signal changes during simulation.

## Learning Outcomes
- Understanding sequential circuit design
- Implementing a traffic light controller using Verilog
- Writing testbenches for simulation
- Verifying digital circuits using Icarus Verilog and GTKWave

## Author
Computer Science and Engineering Student

