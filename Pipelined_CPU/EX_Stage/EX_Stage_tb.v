`timescale 1ns/1ps
module EX_Stage_tb();
reg clock;
reg reset;
   
reg [31:0]read_data2;
reg [31:0]read_data1;
reg [31:0] PC_plus_4;
reg [31:0] sign_extended;
reg [4:0] rd;
reg [4:0] rs;
reg [4:0] rt;
reg [1:0] ALUOp;
reg ALUSrc;
reg RegDst;
reg Branch;
reg MemToReg;
reg MemRead;
reg MemWrite;
reg RegWrite;
wire [31:0] ALU_Result_out;
wire [31:0] write_data_out;
wire zero_out;
wire [4:0] write_register_out;
wire Branch_out;
wire RegWrite_out;
wire MemRead_out;
wire MemToReg_out;
wire MemWrite_out;
wire [31:0] BranchTarget_out;
wire PCSrc_out;

EX_Stage uut(
.clock(clock),
.reset(reset),
   
.read_data2(read_data2),
.read_data1(read_data1),
.PC_plus_4(PC_plus_4),
.sign_extended(sign_extended),
.rd(rd),
.rs(rs),
.rt(rt),
.ALUOp(ALUOp),
.ALUSrc(ALUSrc),
.RegDst(RegDst),
. Branch(Branch),
. MemToReg(MemToReg),
. MemRead(MemRead),
. MemWrite(MemWrite),
. RegWrite(RegWrite),
.ALU_Result_out(ALU_Result_out),
.write_data_out(write_data_out),
.zero_out(zero_out),
.write_register_out(write_register_out),
.Branch_out(Branch_out),
.RegWrite_out(RegWrite_out),
.MemRead_out(MemRead_out),
.MemToReg_out(MemToReg_out),
.MemWrite_out(MemWrite_out),
.BranchTarget_out(BranchTarget_out),
.PCSrc_out(PCSrc_out)
);
always #5 clock=~clock;
initial begin
    clock=0; reset=1; read_data1=0; read_data2=0; PC_plus_4=0; sign_extended=0; rd=0; rs=0; rt=0; ALUOp=0; ALUSrc=0; MemRead=0; MemToReg=0;
    MemWrite=0; Branch=0; RegDst=0; RegWrite=0;
    $monitor("clock=%d, reset=%d , ALU=%d, WriteReg=%d, MemRead=%b, RegWrite=%b, Zero=%b, PCSrc=%b, Branh=%d, BranchTarget=%d",
    clock,reset,ALU_Result_out, write_register_out,MemRead_out,
    RegWrite_out,zero_out,PCSrc_out,Branch_out,BranchTarget_out);
    #12;
    reset=0;
    //sw
    read_data1=10; read_data2=20; sign_extended=4; PC_plus_4=100; rt=9; rd=5; ALUOp=2'b00; ALUSrc=1; RegDst=0; Branch=0; MemWrite=1;
    
    #12;
    //lw
    read_data1=10; sign_extended=4; PC_plus_4=104; ALUOp=2'b00; ALUSrc=1; Branch=1; MemWrite=0; RegWrite=1; RegDst=0;
    MemRead=1; MemToReg=1;
    #12;
    //beq
    read_data1=10; read_data2=10; sign_extended=3; PC_plus_4=108; ALUOp=2'b01; ALUSrc=0; Branch=1; MemWrite=0; RegWrite=0;
    MemRead=0; MemToReg=0;
    #10;
    $finish;

end
endmodule

//inputları reg , otputpalrı wire, virgulerei noktaı virgul, boşlukları sil