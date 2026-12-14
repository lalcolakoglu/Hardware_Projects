module EX_Stage(
    input clock,
    input reset,
   
    input [31:0]read_data2,
    input [31:0]read_data1,
    input [31:0] PC_plus_4,
    input [31:0] sign_extended,
    input [4:0] rd,
    input [4:0] rs,
    input [4:0] rt,
    input [1:0] ALUOp,
    input ALUSrc,
    input RegDst,
    input Branch,
    input MemToReg,
    input MemRead,
    input MemWrite,
    input RegWrite,
    output [31:0] ALU_Result_out,
    output [31:0] write_data_out,
    output zero_out,
    output [4:0] write_register_out,
    output Branch_out,
    output RegWrite_out,
    output MemRead_out,
    output MemToReg_out,
    output MemWrite_out,
    output [31:0] BranchTarget_out,
    output PCSrc_out
    
);
wire [31:0] ALUB;
wire [4:0] write_register;
wire [31:0] ALU_Result;
wire [2:0] ALU_Control;
wire zero;
assign write_register=RegDst?rd:rt;
assign ALUB=ALUSrc?sign_extended:read_data2;
wire PCSrc;
wire [31:0]BranchTarget;
assign PCSrc=Branch&zero;
assign BranchTarget= PC_plus_4 + (sign_extended<<2);
assign PCSrc_out=PCSrc;
assign BranchTarget_out=BranchTarget;
EX_MEM exmem(
    .clock(clock),
    .reset(reset),
    .ALU_Result_in(ALU_Result),
    .write_data_in(read_data2),
    .zero_in(zero),
    .write_register_in(write_register),
    .Branch_in(Branch),
    .BranchTarget_in(BranchTarget),
    .MemRead_in(MemRead),
    .MemWrite_in(MemWrite),
    .MemToReg_in(MemToReg),
    .RegWrite_in(RegWrite),

    .ALU_Result_out(ALU_Result_out),
    .write_data_out(write_data_out),
    .BranchTarget_out(BranchTarget_out),
    .zero_out(zero_out),
    .write_register_out(write_register_out),
    .Branch_out(Branch_out),
    .MemRead_out(MemRead_out),
    .MemWrite_out(MemWrite_out),
    .MemToReg_out(MemToReg_out),
    .RegWrite_out(RegWrite_out)
);
ALU alu(
    .A(read_data1),
    .B(ALUB),
    .ALUControl(ALU_Control),
    .result(ALU_Result),
    .zero(zero)
);
ALU_Control aluc(
    .ALUOp(ALUOp),
    .func(6'b000000),
    .ALUControl(ALU_Control)
);

endmodule