module EX_MEM(
    input clock,
    input reset,
    input [31:0]ALU_Result_in,
    input [31:0]write_data_in,
    input zero_in,
    input [4:0]write_register_in,
    input [31:0]BranchTarget_in,
    input Branch_in,
    input MemRead_in,
    input MemWrite_in,
    input MemToReg_in,
    input RegWrite_in,

    output reg [31:0]ALU_Result_out,
    output reg [31:0]write_data_out,
    output reg [31:0]BranchTarget_out,
    output reg zero_out,
    output reg [4:0]write_register_out,
    output reg Branch_out,
    output reg MemRead_out,
    output reg MemWrite_out,
    output reg MemToReg_out,
    output reg RegWrite_out
);
always @(posedge clock)begin
    if(reset) begin
        ALU_Result_out<=32'b0;
        write_data_out<=32'b0;
        BranchTarget_out<=32'b0;
        zero_out<=0;
        write_register_out<=5'b0;
        Branch_out<=0;
        MemRead_out<=0;
        MemWrite_out<=0;
        MemToReg_out<=0;
        RegWrite_out<=0;
    end
    else begin
        Branch_out<=Branch_in;
        MemRead_out<=MemRead_in;
        MemWrite_out<=MemWrite_in;
        MemToReg_out<=MemToReg_in;
        RegWrite_out<=RegWrite_in;
        
        write_register_out<=write_register_in; //rt rd
        zero_out<=zero_in;
        ALU_Result_out<=ALU_Result_in;
        BranchTarget_out<=BranchTarget_in;
        write_data_out<=write_data_in;
    end
end
endmodule