`timescale 1ps/1ps
module IF_Stage_tb();
reg clock;
reg reset;
wire [31:0] instruction_out;
wire [31:0] PC_plus_4_out;

IF_Stage uut(
    .reset(reset),
    .clock(clock),
    .instruction_out(instruction_out),
    .PC_plus_4_out(PC_plus_4_out)
);

always #5 clock=~clock;
initial begin
    clock=0; reset=1;
    $monitor("inst.=%b, PC+4=%d, clock=%d, reset=%d",instruction_out,PC_plus_4_out,clock,reset);
    
    #12;
    reset=0;
    #40;
    $finish;


end
endmodule