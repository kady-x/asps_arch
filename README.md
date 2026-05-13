# 🚗 Alamein Smart Parking System (ASPS™)

**ASPS™** is a robust, modular Verilog implementation of an automated parking management system designed for FPGA (DE10-Lite). It features a real-time car counter, cost calculation based on parking duration, and an interactive web-based simulator.

---

## 🌟 Key Features
- **Smart Counting:** Tracks up to 3 cars with full/empty indicators.
- **Dynamic Billing:** Calculates parking fees automatically based on a global system clock.
- **Fault Detection:** Alarms for wrong directions (e.g., car entering twice or exiting without entering).
- **Dual Display Mode:** Toggle between showing the current car ID and the calculated parking cost on 7-segment displays.
- **Hardware Optimized:** Includes debouncers and edge detectors for stable FPGA physical button interfacing.
- **Interactive Simulator:** A built-in HTML/JS visualizer to test logic without hardware.

---

## 📂 Project Structure
```bash
ASPS_Project/
├── src/                # Verilog RTL Source Code
│   ├── asps_top.v      # Top-level module
│   ├── asps_fsm.v      # Core Finite State Machine
│   └── ...             # Sub-modules (Counter, Calc, etc.)
├── tests/              # Simulation & Testbenches
│   └── asps_tb.v       # Main testbench for ModelSim
├── simulator/          # Web-based Visual Simulator
│   └── ASPS_Simulator.html
└── README.md           # You are here!
```

---

## 🚀 How to Run

### 1. Visual Simulator (Easiest)
Simply open `simulator/ASPS_Simulator.html` in any web browser to interact with the system logic visually.

### 2. ModelSim Simulation
1. Create a new project in ModelSim.
2. Add all files from the `src/` directory.
3. Add the testbench from `tests/asps_tb.v`.
4. Compile and run the simulation to view the waveforms.

### 3. FPGA Deployment (Intel Quartus)
1. Create a new Quartus project.
2. Target **MAX 10 (10M50DAF484C7G)** for DE10-Lite.
3. Import the files from `src/`.
4. Use the Pin Planner to map inputs/outputs to the board's switches, buttons, and HEX displays.

---

## 🛠️ Technologies Used
- **Language:** Verilog HDL
- **Simulation:** ModelSim / QuestaSim
- **Hardware:** Intel/Altera DE10-Lite (MAX 10 FPGA)
- **Visualization:** HTML5, CSS3, JavaScript

---

## ✍️ Author
**Mohamed** - *Computer Architecture Student*

---
*Created as part of the Term 4 Computer Architecture Project.*
