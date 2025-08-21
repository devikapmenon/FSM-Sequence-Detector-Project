FSM Sequence Detector (Verilog)

Project Overview
This project implements a Finite State Machine (FSM) in Verilog HDL to detect a specific input sequence.
The design is simulated using Icarus Verilog and waveforms are visualized with GTKWave.
FSMs are widely used in digital design, communication protocols, and embedded systems — making this project a solid showcase of Verilog fundamentals.

⚙Features
Implements a Moore FSM for sequence detection
Written in Verilog HDL (fsm.v)
Includes a Testbench (fsm_tb.v)
Simulation using Icarus Verilog (iverilog + vvp)
Waveform analysis using GTKWave

Theory
What is an FSM?
A Finite State Machine is a digital circuit that transitions between states based on inputs and clock cycles.
Moore FSM: Output depends only on the current state
Mealy FSM: Output depends on the current state and inputs
Why is this important?
FSMs form the basis of protocols (UART, Ethernet, I2C, SPI)
Used in traffic lights, vending machines, sequence detectors, CPUs
Every hardware engineer must be comfortable coding and explaining FSMs

How to Run
1Compile FSM and Testbench
iverilog -o fsm_tb fsm.v fsm_tb.v
2Run Simulation
vvp fsm_tb
3️⃣ View Waveforms in GTKWave
gtkwave fsm.vcd

Sample Output Explanation
The FSM transitions through states when the correct input sequence is applied
Output goes HIGH (1) when sequence is detected

Key Learning Outcomes
Writing FSMs in Verilog
Designing Testbenches for simulation
Using Icarus Verilog & GTKWave
