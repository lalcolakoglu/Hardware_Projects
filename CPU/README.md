## FPGA Implementation – Quartus Prime Lite

The single-cycle MIPS CPU was synthesized using Intel Quartus Prime Lite targeting the Cyclone V FPGA family.

### Synthesis Results

| Module | Combinational ALUTs | Dedicated Logic Registers | Block Memory Bits | DSP Blocks | Pins | Virtual Pins
|---|---:|---:|---:|---:|---:|---:|
| CPU | 3198 (14) | 8328 (0) | 0 | 0 | 10 | 0 |
| CPU Datapath | 3177 (32) | 8320 (0) | 0 | 0 | 0 | 0 |
| ALU | 33 (33) | 0 (0) | 0 | 0 | 0 | 0 |
| ALU Control | 1 (1) | 0 (0) | 0 | 0 | 0 | 0 |
| Control Unit | 5 (5) | 0 (0) | 0 | 0 | 0 | 0 |
| Data Memory | 3038 (3038) | 8192 (8192) | 0 | 0 | 0 | 0 |
| Register File | 68 (68) | 128 (128) | 0 | 0 | 0 | 0 |
| Instruction Memory | 6 (6) | 0 (0) | 0 | 0 | 0 | 0 |
| Program Counter | 1 (1) | 8 (8) | 0 | 0 | 0 | 0 |

![Synthesis Results](images/synthesis_results.png)

### Resource Utilization

- Estimated Logic Utilization: 5621 ALMs
- Combinational ALUT Usage: 3198
- Dedicated Logic Registers: 8328
- Total DSP Blocks: 0
- I/O Pins: 10

![Resource Utilization](images/resource_utilization.png)

### RTL Architecture

![RTL Architecture](images/rtl_architecture.png)

### Tools

- Verilog HDL
- Intel Quartus Prime Lite
- Icarus Verilog
- Visual Studio Code