module IF_Stage(
    
    input clock,
    input reset,
    output wire [31:0] instruction_out,
    output wire [31:0] PC_plus_4_out
);

wire [31:0] PC;
wire [31:0] next_PC;
wire [31:0] instruction;
wire [31:0] PC_plus_4;

assign next_PC = PC + 4;
assign PC_plus_4 = PC + 4;

Program_Counter pc(
    .reset(reset),
    .clock(clock),
    .next(next_PC),
    .PC(PC)
);
Instruction_Memory im(
    .instruction(instruction),
    .address(PC)
);
IF_ID if_id(
    .clock(clock),
    .reset(reset),
    .instruction_in(instruction),
    .PC_plus_4_in(PC_plus_4),
    .instruction_out(instruction_out),
    .PC_plus_4_out(PC_plus_4_out)
);

endmodule
