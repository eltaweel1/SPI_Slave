# SPI Slave Interface & UVM Verification Environment

An industrial-grade Universal Verification Methodology (UVM) environment and RTL design for a Synchronous Serial Peripheral Interface (SPI) Slave, integrated with a Single-Port RAM.

---

## 📌 Project Overview
This project demonstrates a complete Digital Design and Advanced Functional Verification flow. It features a robust **SPI Slave Interface** designed in Verilog HDL, paired with a complete, scalable **UVM testbench** built from scratch in SystemVerilog to ensure 100% design correctness.

---

## 🛠️ Key Features

### 1. RTL Design (SPI Slave)
* **Synchronized Communication:** Full implementation of serial-to-parallel and parallel-to-serial data conversion.
* **FSM-Driven Protocol:** A robust Finite State Machine (FSM) handles SPI protocol states securely (Address Setup, Write Cycles, Read Cycles).
* **Memory Integration:** Connected seamlessly with an on-chip Single-Port RAM for data storage.

### 2. Advanced Verification (UVM Environment)
* **Standard Architecture:** Modular environment utilizing UVM Factory Overrides, Component Phasing, and TLM ports for maximum reusability.
* **Full Component Suite:** Contains custom-built UVM components: `UVM Driver`, `UVM Monitor`, `UVM Agents`, and a self-checking `UVM Scoreboard`.
* **Constrained-Random Testing:** Stimulus generation to stress-test the design against corner cases.
* **100% Coverage Target:** Achieved **100% Functional and Code Coverage** through comprehensive coverage metrics.
* **Dynamic Checking:** Integrated **SystemVerilog Assertions (SVA)** for real-time protocol violation checks during high-speed operations.

### 3. FPGA & Tool Flow
* Automated simulation and synthesis using custom **TCL scripts ("do files")**.
* Tested and verified using **Siemens EDA's Questa Sim** and **Xilinx Vivado**.

---

## 🏗️ Verification Architecture

The testbench structure follows the standard UVM hierarchy:
```text
uvm_test
└── uvm_env
    ├── spi_agent (Active)
    │   ├── spi_sequencer
    │   ├── spi_driver
    │   └── spi_monitor
    ├── spi_scoreboard (Self-Checking)
    └── spi_coverage_collector
