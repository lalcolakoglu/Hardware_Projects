module Control_Unit(
    input [5:0] opcode,
    output reg [1:0] ALUOp,
    output reg Branch,
    output reg RegWrite,
    output reg RegDst,
    output reg ALUSrc,
    
    output reg MemRead,
    output reg MemWrite,
    output reg MemToReg
);
always @(*)begin
    Branch=0; RegDst=0; RegWrite=0; ALUSrc=0; ALUOp=2'b0; MemRead=0; MemToReg=0; MemWrite=0;
    case (opcode)
        6'b000000: begin
            Branch=0; RegDst=1; RegWrite=1; ALUSrc=0; ALUOp=2'b10; MemRead=0; MemToReg=0; MemWrite=0;
        end
         6'b100011: begin  
            RegDst=0; ALUSrc=1; MemToReg=1; RegWrite=1; MemRead=1; MemWrite=0; Branch=0; ALUOp=2'b00;
        end
        6'b101011: begin 
            RegDst=0; ALUSrc=1; MemToReg=0; RegWrite=0; MemRead=0; MemWrite=1; Branch=0; ALUOp=2'b00;
        end
        6'b000100: begin 
            RegDst=0; ALUSrc=0; MemToReg=0; RegWrite=0; MemRead=0; MemWrite=0; Branch=1; ALUOp=2'b01;
        end
    endcase
end
endmodule