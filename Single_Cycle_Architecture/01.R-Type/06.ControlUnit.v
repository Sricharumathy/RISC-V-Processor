module controlunit(input [6:0] opcode,
input [2:0] func3,
input [6:0] func7,
input zero,
output reg PCSrc,
output reg ResultSrc,
output reg MemWrite,
output reg [2:0] ALUControl,
output reg ALUSrc,
output reg [1:0]ImmSrc,
output reg RegWrite);
always @(*) begin
    case(op)

        // R-type instruction
        7'b0110011: begin
            RegWrite = 1'b1;
            ALUSrc   = 1'b0;
            MemWrite = 1'b0;
            ResultSrc = 1'b0;
            ImmSrc   = 2'b00;
            PCSrc    = 1'b0;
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
