module instruction_memory(input [31:0] A,output reg [31:0] Instr);
reg [31:0] Imem [31:0];
always @(*) begin
Instr=Imem[A[6:2]];
end
endmodule
