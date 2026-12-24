module controlunit(input [6:0] opcode,
input [2:0] func3,
input [6:0] func7,
input zero,
output reg PCSrc,
output reg ResultSrc,
output reg MemWrite,
output reg [2:0] ALUControl,
output reg ALUSrc,
output reg [1:0] ImmSrc,
output reg RegWrite
);
always @(*) begin
// Default control signals
PCSrc      = 1'b0;
ResultSrc  = 1'b0;
MemWrite   = 1'b0;
ALUControl = 3'b111;
ALUSrc     = 1'b0;
ImmSrc     = 2'b00;
RegWrite   = 1'b0;
case(opcode)
// R-type instruction
7'b0110011: begin
 RegWrite  = 1'b1;
 ALUSrc    = 1'b0;
 MemWrite  = 1'b0;
 ResultSrc = 1'b0;
 ImmSrc    = 2'b00;
 PCSrc     = 1'b0;
// ALU Decoder
case(func3)
3'b000: begin
if(func7 == 7'b0000000)
ALUControl = 3'b000; // ADD
else if(func7 == 7'b0100000)
ALUControl = 3'b001; // SUB
else
ALUControl = 3'b111;
end
3'b111: begin
if(func7 == 7'b0000000)
ALUControl = 3'b010; // AND
else
ALUControl = 3'b111;
end
3'b110: begin
if(func7 == 7'b0000000)
ALUControl = 3'b011; // OR
else
ALUControl = 3'b111;
end
3'b100: begin
if(func7 == 7'b0000000)
ALUControl = 3'b100; // XOR
else
ALUControl = 3'b111;
end
3'b010: begin
if(func7 == 7'b0000000)
ALUControl = 3'b101; // SLT
else
ALUControl = 3'b111;
end
3'b011: begin
if(func7 == 7'b0000000)
ALUControl = 3'b110; // SLTU
else
ALUControl = 3'b111;
end
default: ALUControl = 3'b111;
endcase
end
default: begin
RegWrite = 1'b0;
ALUSrc   = 1'b0;
MemWrite = 1'b0;
ResultSrc = 1'b0;
ImmSrc   = 2'b00;
PCSrc    = 1'b0;
end
endcase
end
endmodule
