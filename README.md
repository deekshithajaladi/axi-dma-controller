# AXI-Based DMA Controller for High-Speed Data Transfer

## Overview

This project implements an AXI-inspired DMA (Direct Memory Access) Controller in Verilog to study high-speed data transfer mechanisms, burst transactions, address generation, FSM-controlled sequencing, and performance analysis.

The design supports:

* Memory-to-Peripheral data transfers
* Peripheral-to-Memory data transfers
* Burst-based address generation
* FSM-controlled transaction sequencing
* AXI-style handshake flow
* Performance monitoring using cycle counting

RTL simulation and waveform debugging were performed using **Icarus Verilog** and **GTKWave** on Ubuntu Linux.

---

## Project Objectives

* Understand DMA-based data movement without CPU intervention
* Study AXI-style read and write transaction flow
* Implement burst transfer support
* Analyze latency and throughput using performance counters
* Verify functionality through waveform-based debugging

---

## Architecture

```text
                   +------------------+
                   |     DMA FSM      |
                   +--------+---------+
                            |
                            v
                   +------------------+
                   | Address Generator|
                   +--------+---------+
                            |
                            v
                   +------------------+
                   |  DMA Data Path   |
                   +--------+---------+
                            |
              +-------------+-------------+
              |                           |
              v                           v

        Memory Array              Peripheral Array
                            |
                            v
                   +------------------+
                   | Performance      |
                   | Counter          |
                   +------------------+
```

---

## Features

### 1. Address Generator

* Generates source and destination addresses
* Supports burst-based address progression
* Increments addresses by 4 bytes per transfer

### 2. DMA FSM

Implemented state machine with the following states:

* IDLE
* READ_REQ
* READ_WAIT
* WRITE_REQ
* WRITE_WAIT
* DONE

The FSM transitions are controlled using AXI-style handshakes.

### 3. AXI-Style Handshake Support

The controller models:

* ARREADY
* RLAST
* AWREADY
* BVALID

to emulate transaction flow and transfer completion.

### 4. Bidirectional Data Transfers

#### Memory → Peripheral

```text
Memory Array
      |
      v
DMA
      |
      v
Peripheral Array
```

#### Peripheral → Memory

```text
Peripheral Array
      |
      v
DMA
      |
      v
Memory Array
```

### 5. Performance Counter

A cycle counter was implemented to measure:

* DMA transfer latency
* Burst completion cycles
* Relative transfer efficiency

---

## Directory Structure

```text
axi_dma_controller
│
├── rtl
│   ├── address_gen.v
│   ├── dma_fsm.v
│   ├── axi_read.v
│   ├── axi_write.v
│   ├── dma_top.v
│   ├── perf_counter.v
│   ├── dma_perf_top.v
│   ├── dma_data_path.v
│   └── dma_data_path_bidir.v
│
├── tb
│   ├── address_gen_tb.v
│   ├── dma_fsm_tb.v
│   ├── axi_read_tb.v
│   ├── axi_write_tb.v
│   ├── dma_top_tb.v
│   ├── perf_counter_tb.v
│   ├── dma_perf_top_tb.v
│   ├── dma_data_path_tb.v
│   └── dma_data_path_bidir_tb.v
│
├── screenshots
│
└── README.md
```

---

## Verification Environment

### Simulator

* Icarus Verilog

### Waveform Viewer

* GTKWave

### Verification Methodology

* RTL simulation
* Waveform analysis
* State transition verification
* Address generation validation
* Burst transfer verification
* Data movement verification
* Performance measurement

---

## Simulation Results

### Address Generation

![Address Generation](screenshots/address_generation_waveform.png)

### Burst Address Generation

![Burst Address Generation](screenshots/burst_address_generation.png)

### DMA FSM Handshake Verification

![DMA FSM](screenshots/dma_fsm_handshake.png)

### AXI Read Transaction

![AXI Read](screenshots/axi_read_transaction.png)

### AXI Write Transaction

![AXI Write](screenshots/axi_write_transaction.png)

### Complete DMA Transfer

![DMA Transfer](screenshots/dma_complete_transfer.png)

### DMA Performance Counter

![Performance Counter](screenshots/dma_cycle_counter.png)

### DMA Performance Measurement

![Performance](screenshots/dma_performance_measurement.png)

### Memory to Peripheral Transfer

![Memory to Peripheral](screenshots/mem_to_periph_transfer.png)

### Peripheral to Memory Transfer

![Peripheral to Memory](screenshots/periph_to_mem_transfer.png)

---

## Key Learnings

* DMA architecture and data movement
* AXI-style transaction sequencing
* FSM-based controller design
* Burst transfer optimization
* RTL verification methodology
* Waveform debugging techniques
* Latency and throughput analysis

---

## Future Improvements

* Full AXI4 compliance
* Scatter-Gather DMA support
* Interrupt generation
* Configurable burst sizes
* Multiple outstanding transactions
* UVM-based verification environment

---

## Author

**Deekshitha Jaladi**

Electronics and Communication Engineering (ECE)
