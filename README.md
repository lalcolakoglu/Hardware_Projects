This contains my digital design projects written in Verilog.

## Completed

### Logic Gates
- AND gate
- OR gate
- NOT gate
- XOR gate

### Multiplexers
- 2-to-1 MUX (1 bit)
- 2-to-1 MUX (4 bit)
- 4-to-1 MUX (if-else)
- 4-to-1 MUX (case)
- 8-to-1 MUX

### Decoders
- 2-to-4 (case)
- 2-to-4 (if-else)

### Encoders
- 4-to-2 (case)
- 4-to-2 (if-else)
- 4-to-2 priority encoder

### Adders
- Half Adder
- Full Adder (using 2 half adders and 1 or gate)
- 4-bit Ripple Carry Adder

### ALU
- 4-bit ALU
 -Addition
 -Subtraction
 -AND
 -OR

 ### Sequential Logic
 - 4-bit Register with synchronous reset

 ### Flip-Flops
 - 4-bit D Flip-Flop
 - 4-bit T Flip-Flop
 - 4-bit JK Flip-Flop
 - 4-bit SR Flip-Flop

 ### Counters
 - 4-bit Synchronous Up Counter
 - 4-bit Synchronous Down Counter

 ### Register File
- 8 registers
- 4-bit data width
- Synchronous reset
- Write enable
- Two combinational read ports

### Finite State Machine (FSM)
- 2-State FSM
- Traffic Light FSM
- Elevator FSM

### Memory
- 8x4 Memory

### Comparator
- 4-bit Comparator
- Parameterized Comparator

### UART
- UART Transmitter (8-bit data, LSB first, parameterized clock cycles per bit)

### Instruction Decoder

- 8-bit instruction decoder
- ADD, SUB, LOAD, STORE
- Register and operand extraction

### Control Unit
- MIPS-style Control Unit
- ALU Control
- 2-bit ALU integration
- Supported R-type instructions: ADD, SUB, AND, OR
- LW and BEQ control

### Single-cycle MIPS CPU
- Program Counter (PC)
- Instruction Memory
- Instruction Field Extraction
- Register File
- Sign Extension
- Data Memory
- Integrated Control Unit, ALU Control, and 32-bit ALU
- R-type instructions: ADD, SUB, AND, OR
- Memory instructions: LW, SW
- Branch instruction: BEQ
- PC + 4 and branch target calculation
- CPU datapath and integration testbench
- Functional Simulation using Icarus Verilog

## Future Projects

### Pipelined MIPS CPU 
- Five-stage pipeline: IF, ID, EX, MEM, WB
- Pipeline registers
- Data hazard detection
- Forwarding and stalling
- Control hazard handling

### SystemVerilog RTL Projects 
- SystemVerilog fundamentals
- Advanced testbenches
- Assertions
- Parameterized hardware modules

### ASIC-Oriented RTL Design 
- Synthesis constraints
- Static Timing Analysis (STA)
- Area optimization
- Power optimization
- RTL design practices

### Advanced Digital Hardware 
- UART controller
- SPI controller
- Cache design
- CPU control unit development
- RISC-V processor

## Tools
- Verilog
- Icarus Verilog
- VS code

## Author
Lal Çolakoğlu


