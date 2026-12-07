module MEM_WB(
    input clock,
    input reset,
    input [31:0]memory_read_data_in,
    input [31:0] ALU_Result_in,
    input [4:0]write_register_in,
    input MemToReg_in,
    input RegWrite_in,

    output reg [31:0]memory_read_data_out,
    output reg [31:0] ALU_Result_out,
    output reg [4:0]write_register_out,
    output reg MemToReg_out,
    output reg RegWrite_out
);

always @(posedge clock)begin
    if (reset) begin
        memory_read_data_out<=32'b0;
        ALU_Result_out<=32'b0;
        write_register_out<=5'b0;
        MemToReg_out<=0;
        RegWrite_out<=0;
    end
    else begin
        memory_read_data_out<=memory_read_data_in;
        ALU_Result_out<=ALU_Result_in;
        write_register_out<=write_register_in;
        MemToReg_out<=MemToReg_in;
        RegWrite_out<=RegWrite_in;
    end
        
    
    
end
endmodule