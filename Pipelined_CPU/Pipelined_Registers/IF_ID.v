module IF_ID(
    input clock,
    input reset,
    input [31:0]instruction_in,
    input [31:0]PC_plus_4_in,
    output reg [31:0] instruction_out,
    output reg [31:0] PC_plus_4_out
);


always @(posedge clock) begin
    if(reset) begin
        instruction_out<=32'b0;
        PC_plus_4_out<=32'b0;
    end
    else begin
        instruction_out<=instruction_in;
        PC_plus_4_out<=PC_plus_4_in;
    end
end


endmodule