## FPGA Implementation – Quartus Prime Lite

The single-cycle MIPS CPU was synthesized using Intel Quartus Prime Lite targeting the Cyclone V FPGA family.

### Analysis & Synthesis - Entity Resource Usage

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

### Fitter Resource Utilization

- Final Logic Utilization: 4163 ALMs(%14)
- Total Registers: 8328
- Total Pins: 10/240(%4)
- RAM Blocks: 0/446
- DSP Blocks: 0/150

![Resource Utilization](images/resource_utilization.png)

### Fitter Results

| Resource | Usage | Device Capacity | Utilization |
|---|---:|---:|---:|
| Logic Utilization (ALMs) | 4163 | 29080 | 14% |
| Total Registers | 8328 | - | - |
| Total Pins | 10 | 240 | 4% |
| Block Memory Bits | 0 | 4567040 | 0% |
| RAM Blocks | 0 | 446 | 0% |
| DSP Blocks | 0 | 150 | 0% |

![Fitter Results](images/fitter_results.png)

### Functional Verification

The CPU was simulated using Icarus Verilog.

| Instuction Test | Result |
|---|---:|
| Load Word | PASS |
| Branch Not Taken | PASS |
| Branch Taken | PASS |

![Functional Verification](images/functional_verification.png)

### RTL Optimization

Two RTL modifications were evaluated:

- Extracting the memory word address into a separate wire.
- Removing the unused input from the Data Memory module.

Both modifications preserved functional behaviour but did not reduce the synthesis resource utilization. 

The Data Memory uses 8192 logic registers instead of embedded RAM blocks. Its asynchornous read architecture is a potential limitation for FPGA memory inference.

### RTL Architecture

![RTL Architecture](images/rtl_architecture.png)

### Tools

- Verilog HDL
- Intel Quartus Prime Lite
- Icarus Verilog
- Visual Studio Code