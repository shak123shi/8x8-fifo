# 8x8 FIFO Verilog Design

This project implements an 8x8 FIFO (First-In-First-Out) memory buffer using Verilog HDL.
The design supports synchronous read and write operations along with status flags.

---

## Features
- 8-bit data width and depth of 8
- Separate read and write enable signals
- Full and Empty flag generation
- Synchronous operation using clock
- Testbench included for simulation

---

## Project Structure
- `fifo8x8.v` → FIFO design module  
- `fifo8x8_tb.v` → Testbench for simulation  

---

## Working Principle
The FIFO uses:
- **Write Pointer** → Points to the location where data is written  
- **Read Pointer** → Points to the location from where data is read  

### Conditions:
- **FIFO Full** - When next write position equals read pointer  
- **FIFO Empty** - When read pointer equals write pointer  

---

## How to Run
1. Open project in Vivado / ModelSim  
2. Add design and testbench files  
3. Run simulation  
4. Observe waveform for verification  

---
