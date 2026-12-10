module ID_Stage(
    input clock,
    input reset,
    input [31:0] instruction_out,
    input [31:0] PC_plus_4_out,


    
    input [31:0]memory_read_data_out,
    input [31:0] ALU_Result_out,
    input [4:0]write_register_out,
    input MemToReg_out,
    input RegWrite_out
);

wire [31:0]write_data;
assign write_data=MemToReg_out?memory_read_data_out:ALU_Result_out;

wire [5:0] opcode;
wire [4:0] rs;
wire [4:0] rt;
wire [4:0] rd;
wire [4:0] shamt;
wire [5:0] func;
wire [15:0] immediate;
wire [31:0] extended;
wire [4:0]write_register;

wire [31:0] read_data1;
wire [31:0] read_data2;
wire RegWrite;


wire [1:0] ALUOp;
wire Branch;

wire RegDst;
wire ALUSrc;
wire MemRead;
wire MemWrite;
wire MemToReg;

Instruction_Field instf(
    .instruction(instruction_out),
    .opcode(opcode),
    .rs(rs),
    .rt(rt),
    .rd(rd),
    .shamt(shamt),
    .func(func),
    .immediate(immediate)
);

Register_File rf(
    .clock(clock),
    .reset(reset),
    .read_register1(rs),
    .read_register2(rt),
    .write_register(write_register_out),
    .write_data(write_data),
    .read_data1(read_data1),
    .read_data2(read_data2),
    .RegWrite(RegWrite_out)
);

Sign_Extension se(
    .immediate(immediate),
    .extended(extended)
);

Control_Unit co(
    .opcode(opcode),
    .ALUOp(ALUOp),
    .Branch(Branch),
    .RegWrite(RegWrite),
    .RegDst(RegDst),
    .ALUSrc(ALUSrc),
    .MemRead(MemRead),
    .MemWrite(MemWrite),
    .MemToReg(MemToReg)
);

ID_EX idex(
    .clock(clock),
    .reset(reset),
    .PC_plus_4_in(PC_plus_4_out),
    .read_data1_in(read_data1),
    .read_data2_in(read_data2),
    .sign_extended_in(extended),
    .rd_in(rd),
    .rs_in(rs),
    .rt_in(rt),
    .RegDst_in(RegDst),
    .RegWrite_in(RegWrite),
    .ALUSrc_in(ALUSrc),
    .ALUOp_in(ALUOp),
    .Branch_in(Branch),
    .MemRead_in(MemRead),
    .MemWrite_in(MemWrite),
    .MemToReg_in(MemToReg)

);
endmodule