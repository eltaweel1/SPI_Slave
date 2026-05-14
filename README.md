"# SPI_Slave" 
# 📡 SPI Slave RTL Design

[![Verilog](https://img.shields.io/badge/Language-Verilog%20/%20SystemVerilog-blue.svg)](https://en.wikipedia.org/wiki/Verilog)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Contributions-Welcome](https://img.shields.io/badge/Contributions-Welcome-brightgreen.svg)](####)

An efficient, robust, and fully synthesizable **SPI (Serial Peripheral Interface) Slave** module implemented in Verilog/SystemVerilog. This design is optimized for FPGA/ASIC implementation, supporting high-speed synchronous data transfer between a microcontroller (Master) and peripheral logic.

---

## 🚀 Features

* **Full Duplex Communication:** Concurrent transmission and reception of serial data.
* **Synchronous Design:** Clean clock-domain synchronization based on the SPI Serial Clock (`SS_n`, `SCLK`).
* **Protocol Accuracy:** Accurate handling of standard SPI signals including active-low Slave Select.
* **Synthesizable RTL:** Written with strict adherence to hardware synthesis guidelines, ready for Vivado, Quartus, or Design Compiler.

---

## 🔌 Pin Description

The module interfaces with the external SPI Master and the internal system logic using the following ports:

### 🌐 SPI Interface (External)
| Pin Name | Type | Width | Description |
| :--- | :---: | :---: | :--- |
| `MOSI` | Input | 1-bit | **Master Out Slave In:** Serial data input from the master. |
| `SCLK` | Input | 1-bit | **Serial Clock:** Synchronizes the data movement. |
| `SS_n` | Input | 1-bit | **Slave Select:** Active-low signal to enable the slave. |
| `MISO` | Output | 1-bit | **Master In Slave Out:** Serial data output to the master. |

### 🧠 System Interface (Internal)
| Pin Name | Type | Width | Description |
| :--- | :---: | :---: | :--- |
| `clk` | Input | 1-bit | Main System Clock. |
| `rst_n` | Input | 1-bit | Asynchronous Active-Low Reset. |
| `tx_data` | Input | 8-bit | Parallel data to be transmitted over MISO. |
| `tx_valid`| Input | 1-bit | Handshake signal indicating `tx_data` is ready. |
| `rx_data` | Output | 8-bit | Received parallel data from MOSI. |
| `rx_valid`| Output | 1-bit | Asserted high when a full byte is successfully received. |

---

## 📊 Block Diagram & Architecture

The design consists of an internal **Finite State Machine (FSM)** and **Shift Registers** that orchestrate the serialization and deserialization of data packets.

```text
       +---------------------------------------------+
       |                  SPI SLAVE                  |
       |                                             |
=====> | MOSI (Serial In)      (Parallel Out) rx_data| =====>
=====> | SCLK                                        |
=====> | SS_n                  (Parallel In)  tx_data| <=====
<===== | MISO (Serial Out)                           |
       |                                             |
       +---------------------------------------------+