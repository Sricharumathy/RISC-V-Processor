module alu(
    input [31:0] SrcA, SrcB,
    input [2:0] alucontrol,
    output reg [31:0] aluresult
);
always @(*) begin
case(alucontrol)
3'b000: aluresult = SrcA + SrcB;
3'b001: aluresult = SrcA - SrcB;
3'b010: aluresult = SrcA & SrcB;
3'b011: aluresult = SrcA | SrcB;
3'b100: aluresult = SrcA ^ SrcB;
3'b101: aluresult = ($signed(SrcA) < $signed(SrcB)) ? 32'd1 : 32'd0;
3'b110: aluresult = (SrcA < SrcB) ? 32'd1 : 32'd0;
default: aluresult = 32'b0;
endcase
end
endmodule
