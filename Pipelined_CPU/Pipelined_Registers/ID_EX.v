module ID_EX(
    input clock,
    input reset,
    input [31:0]PC_plus_4_in,
    input [31:0]read_data1_in,
    input [31:0]read_data2_in,
    input [31:0]sign_extended_in,
    input [4:0]rd_in,
    input [4:0]rs_in,
    input [4:0]rt_in,
    input RegDst_in,
    input RegWrite_in,
    input ALUSrc_in,
    input [1:0]ALUOp_in,
    input Branch_in,
    input MemRead_in,
    input MemWrite_in,
    input MemToReg_in,

    
    output reg [31:0]PC_plus_4_out,
    output reg [31:0]read_data1_out,
    output reg [31:0]read_data2_out,
    output reg [31:0]sign_extended_out,
    output reg [4:0]rd_out,
    output reg [4:0]rt_out,
    output reg [4:0]rs_out,
    output reg RegDst_out,
    output reg RegWrite_out,
    output reg ALUSrc_out,
    output reg [1:0]ALUOp_out,
    output reg Branch_out,
    output reg MemRead_out,
    output reg MemWrite_out,
    output reg MemToReg_out
);

always @(posedge clock)begin
    if(reset)begin
        PC_plus_4_out<=32'b0;
        read_data1_out<=32'b0;
        read_data2_out<=32'b0;
        sign_extended_out<=32'b0;
        rd_out<=5'b0;
        rt_out<=5'b0;
        rs_out<=5'b0;
        RegDst_out<=0;
        RegWrite_out<=0;
        ALUSrc_out<=0;
        ALUOp_out<=2'b0;
        Branch_out<=0;
        MemRead_out<=0;
        MemWrite_out<=0;
        MemToReg_out<=0;
    end
    else begin
        PC_plus_4_out<=PC_plus_4_in;
        read_data1_out<=read_data1_in;
        read_data2_out<=read_data2_in;
        sign_extended_out<=sign_extended_in;
        rd_out<=rd_in;
        rt_out<=rt_in;
        rs_out<=rs_in;
        RegDst_out<=RegDst_in;
        RegWrite_out<=RegWrite_in;
        ALUSrc_out<=ALUSrc_in;
        ALUOp_out<=ALUOp_in;
        Branch_out<=Branch_in;
        MemRead_out<=MemRead_in;
        MemWrite_out<=MemWrite_in;
        MemToReg_out<=MemToReg_in;
    end
end
endmodule