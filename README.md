# FSM Sequence Detector (1011 Detector)

## 📌 Overview
This project implements a **Finite State Machine (FSM)** in Verilog to detect the sequence `1011` in a serial input stream.  
When the sequence is detected, the `detected` output is asserted (`1`).  

This project is simulated using **Icarus Verilog** and waveform analysis is done with **GTKWave**.

---

## 🏗️ FSM Design
- **FSM Type:** Moore Machine
- **States:**
  - `S0` → Initial state (no sequence detected yet)
  - `S1` → Detected `1`
  - `S2` → Detected `10`
  - `S3` → Detected `101`
  - `S4` → Detected `1011` → Output = 1
- After detection, FSM resets appropriately to detect overlapping sequences.

### State Diagram
![FSM Diagram](docs/FSM_Diagram.png)

---

## 📂 Files
- `src/fsm.v` → FSM design  
- `src/fsm_tb.v` → Testbench  
- `sim/fsm.vcd` → Waveform dump (generated during simulation)  
- `docs/waveform.png` → Example GTKWave simulation result  

---

## ⚙️ Simulation Steps

### 1️⃣ Compile
```bash
iverilog -o fsm_tb src/fsm.v src/fsm_tb.v

2️⃣ Run Simulation
vvp fsm_tb

3️⃣ View Waveform
gtkwave sim/fsm.vcd

🖥️ Example Waveform
Detected sequence 1011 makes detected=1:

📖 Learnings
Understood Moore FSM design in Verilog
Learned simulation flow with Icarus Verilog + GTKWave
Gained insights into how sequential circuits detect patterns

🚀 Future Work
Extend FSM to detect multiple patterns
Implement using Mealy FSM
Deploy same FSM design in SystemVerilog UVM Testbench