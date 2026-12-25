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
PCSrc = 1'b0;
ResultSrc = 1'b0;
MemWrite = 1'b0;
ALUControl = 3'b111;
ALUSrc = 1'b0;
ImmSrc = 2'b00;
RegWrite = 1'b0;

case(opcode)

//I-Type
7'b0010011: begin
ALUSrc = 1'b1;
ImmSrc = 2'b01;

case(func3)
3'b000: begin
ALUControl = 3'b000; // ADDI
RegWrite = 1'b1;
end

3'b111: begin
ALUControl = 3'b010; // ANDI
RegWrite = 1'b1;
end

3'b110: begin
ALUControl = 3'b011; // ORI
RegWrite = 1'b1;
end

3'b100: begin
ALUControl = 3'b100; // XORI
RegWrite = 1'b1;
end

3'b010: begin
ALUControl = 3'b101; // SLTI
RegWrite = 1'b1;
end

3'b011: begin
ALUControl = 3'b110; // SLTIU
RegWrite = 1'b1;
end

default: begin
ALUControl = 3'b111;
RegWrite = 1'b0;
end
endcase
end

default: begin
PCSrc = 1'b0;
ResultSrc = 1'b0;
MemWrite = 1'b0;
ALUControl = 3'b111;
ALUSrc = 1'b0;
ImmSrc = 2'b00;
RegWrite = 1'b0;
end

endcase
end
endmodule
