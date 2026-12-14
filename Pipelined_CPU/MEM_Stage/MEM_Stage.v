module MEM_Stage(
    input clock,
    input reset,
    input [31:0] ALU_Result,
    input [31:0] write_data,
    input [4:0] write_register,
    input MemRead,
    input MemWrite,
    input MemToReg,
    input RegWrite,
    output wire[31:0] memory_read_data,
    output wire [31:0] ALU_Result_out,
    output wire [4:0] write_register_out,
    output MemToReg_out,
    output RegWrite_out
);
wire [31:0] read_data;


Data_Memory dm(
    .reset(reset),
    .clock(clock),
    .address(ALU_Result),
    .read(MemRead),
    .write(MemWrite),
    .write_data(write_data),
    .read_data(read_data)
);
MEM_WB mw(
    .clock(clock),
    .reset(reset),
    .memory_read_data_in(read_data),
    .ALU_Result_in(ALU_Result),
    .write_register_in(write_register),
    .MemToReg_in(MemToReg),
    .RegWrite_in(RegWrite),

    .memory_read_data_out(memory_read_data),
    .ALU_Result_out(ALU_Result_out),
    .write_register_out(write_register_out),
    .MemToReg_out(MemToReg_out),
    .RegWrite_out(RegWrite_out)
);
endmodule