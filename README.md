# Traffic Light Controller (Verilog FSM)

This project implements a simple traffic light controller using a Finite State Machine (FSM) in Verilog.

## Features
- Timer-based light transitions (RED → GREEN → YELLOW)
- Pedestrian button support
- Simulation using Icarus Verilog
- Waveform visualization with GTKWave

## States
- RED
- GREEN
- YELLOW

## Simulation Instructions

1. **Compile the code:**

iverilog -o traffic rtl/traffic_light.v tb/traffic_light_tb.v

2. **Run the simulation:**

vvp traffic

3. **Open the waveform**

gtkwave sim/traffic.vcd

## FSM DIAGRAM

      +-------+
      |  RED  |
      +-------+
          |
          v
      +-------+
      | GREEN |
      +-------+
          |
          v
      +--------+
      | YELLOW |
      +--------+
          |
          v
         RED