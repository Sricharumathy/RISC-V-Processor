module Rtype_top(
input clk,rst
);
wire [31:0] pc_next;
wire [31:0] pc_out;
wire [31:0] pc_4;
wire [31:0] pc_target;
wire [31:0] Instr;
wire [4:0] A1,A2,A3;
wire [31:0] RD1,RD2;
wire [31:0] SrcA,SrcB;
wire [31:0] ALUResult;
wire zero;
wire PCSrc;
wire ResultSrc;
wire MemWrite;
wire [2:0] ALUControl;
wire ALUSrc;
wire [1:0] ImmSrc;
wire RegWrite;
wire [31:0] ImmExt;
wire [31:0] ReadData;
wire [31:0] Result;

assign pc_next = PCSrc ? pc_target : pc_4;
assign A1=Instr[19:15];
assign A2=Instr[24:20];
assign A3=Instr[11:7];

pc dut(.clk(clk),.rst(rst),.pc_in(pc_next),.pc_out(pc_out));
pc_4 dut1(.pc_out(pc_out),.pc_next(pc_4));
instruction_memory dut2(.A(pc_out),.Instr(Instr));
registerfile dut3(.clk(clk),.rst(rst),.WE3(RegWrite),.A1(A1),.A2(A2),.A3(A3),.WD3(Result),.RD1(RD1),.RD2(RD2));
alu dut4(.SrcA(SrcA),.SrcB(SrcB),..alucontrol(ALUControl),.aluresult(




