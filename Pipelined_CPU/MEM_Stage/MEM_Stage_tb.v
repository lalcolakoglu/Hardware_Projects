`timescale  1ns/1ps
module MEM_Stage_tb();
reg clock;
reg reset;
reg [31:0] ALU_Result;
reg [31:0] write_data;
reg [4:0] write_register;
reg MemRead;
reg MemWrite;
reg MemToReg;
reg RegWrite;
wire[31:0] memory_read_data;
wire  [31:0] ALU_Result_out;
wire  [4:0] write_register_out;
wire MemToReg_out;
wire RegWrite_out;

MEM_Stage uut(
    .clock(clock),
    .reset(reset),
    .ALU_Result(ALU_Result),
    .write_data(write_data),
    .write_register(write_register),
    .MemRead(MemRead),
    .MemWrite(MemWrite),
    .MemToReg(MemToReg),
    .RegWrite(RegWrite),
    .memory_read_data(memory_read_data),
    .ALU_Result_out(ALU_Result_out),
    .write_register_out(write_register_out),
    .MemToReg_out(MemToReg_out),
    .RegWrite_out(RegWrite_out)
);

always #5 clock=~clock;
initial begin
    clock=0; reset=1; ALU_Result=0; write_data=0; write_register=0; MemRead=0; MemToReg=0; MemWrite=0; RegWrite=0;
    $monitor("clock=%d, reset=%d, ALU_Result=%d, (sw)memory[2]=%d, memory_read_data=%d, write_register=%d, RegWrite=",
    clock,reset,ALU_Result_out,uut.dm.memory[2],memory_read_data,
    write_register_out,RegWrite_out);
    #12;
    reset=0;
    ALU_Result = 32'd8; write_data = 32'd25; write_register = 5'd9; MemRead = 0; MemWrite = 1; MemToReg = 0; RegWrite = 0; //sw
    #12;
    ALU_Result = 32'd8; MemRead = 1; MemWrite = 0; MemToReg = 1; RegWrite = 1; //lw
    #12;
    ALU_Result = 32'd42; write_register = 5'd10; MemRead = 0;  MemWrite = 0; MemToReg = 0; RegWrite = 1;
    #22;
    $finish;

end
endmodule