module registerfile(input clk,rst,WE3,
input [4:0]A1,A2,A3,
input [31:0] WD3,
output [31:0] RD1,RD2);
reg [31:0] register [31:0];
integer k;
always @(posedge clk or posedge rst) begin
if(rst) begin
for(k=1;k<32;k=k+1)
register[k]<=32'h00000000;
end
else if(WE3 && A3 !=0) begin
register[A3]<=WD3;
end
end
assign RD1=register[A1];
assign RD2=register[A2];
endmodule
