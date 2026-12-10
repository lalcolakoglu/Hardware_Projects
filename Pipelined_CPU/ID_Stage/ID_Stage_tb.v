`timescale 1ns/1ps
module ID_Stage_tb();

reg clock;
reg reset;
reg [31:0] instruction_out;
reg [31:0]PC_plus_4_out;
reg [31:0]memory_read_data_out;
reg [31:0]ALU_Result_out;
reg [4:0]write_register_out;
reg  MemToReg_out;
reg RegWrite_out;

ID_Stage uut(
    .clock(clock),
    .reset(reset),
    .instruction_out(instruction_out),
    .PC_plus_4_out(PC_plus_4_out),
    .memory_read_data_out(memory_read_data_out),
    .ALU_Result_out(ALU_Result_out),
    .write_register_out(write_register_out),
    .MemToReg_out(MemToReg_out),
    .RegWrite_out(RegWrite_out)
);

always #5 clock=~clock;
initial begin
    clock=0; reset=1; instruction_out=0;PC_plus_4_out=0;memory_read_data_out=0;ALU_Result_out=0;write_register_out=0;MemToReg_out=0;RegWrite_out=0;
    $monitor("PC+4=%d, Read1=%d, Read2=%d, Immediate=%d, ALUOp=%b, Branch=%b, MemRead=%b, MemWrite=%b, RegWrite=%b",uut.idex.PC_plus_4_out,
    uut.idex.read_data1_out,uut.idex.read_data2_out,uut.idex.sign_extended_out,uut.idex.ALUOp_out,uut.idex.Branch_out,uut.idex.MemRead_out,
    uut.idex.MemWrite_out, uut.idex.RegWrite_out);
    #12;
    reset = 0;

    // SW
    @(negedge clock);
    instruction_out = 32'b10101100000010010000000000000100;
    PC_plus_4_out = 4;

    @(posedge clock);
    #1;
    $display("SW: MemWrite=%b, ALUSrc=%b",
        uut.idex.MemWrite_out, uut.idex.ALUSrc_out);

    // LW
    @(negedge clock);
    instruction_out = 32'b10001100000010000000000000000100;
    PC_plus_4_out = 8;

    @(posedge clock);
    #1;
    $display("LW: MemRead=%b, MemToReg=%b, RegWrite=%b",
        uut.idex.MemRead_out,
        uut.idex.MemToReg_out,
        uut.idex.RegWrite_out);

    // BEQ
    @(negedge clock);
    instruction_out = 32'b00010001000010010000000000000001;
    PC_plus_4_out = 12;

    @(posedge clock);
    #1;
    $display("BEQ: Branch=%b, ALUOp=%b",
        uut.idex.Branch_out,
        uut.idex.ALUOp_out);

    #10;
    $finish;
    

    
end
endmodule