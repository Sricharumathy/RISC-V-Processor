module data_memory(input clk,WE,
input [31:0] A,
input [31:0]WD,
output [31:0] RD);

reg [31:0]D_mem[31:0];
always @(posedge clk) begin
if(WE)
D_mem[A[6:2]]<=WD;
end
assign RD=D_mem[A[6:2]];
endmodule

