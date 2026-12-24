module tb_controlunit();
reg [6:0] opcode;
reg [2:0] func3;
reg [6:0] func7;
reg zero;
wire PCSrc;
wire ResultSrc;
wire MemWrite;
wire [2:0]ALUControl;
wire ALUSrc;
wire [1:0]ImmSrc;
wire RegWrite;

controlunit dut(opcode,func3,func7,zero,PCSrc,ResultSrc,MemWrite,ALUControl,ALUSrc,ImmSrc,RegWrite);

initial begin
// add x4,x5,x6;
opcode=7'b0110011;
func3=3'b000;
func7=7'b0000000;
zero=1'b0;

#10;
 $display("------ CONTROL UNIT OUTPUT ------");
 $display("PCSrc      = %b", PCSrc);
 $display("ResultSrc  = %b", ResultSrc);
 $display("MemWrite   = %b", MemWrite);
 $display("ALUControl = %b", ALUControl);
 $display("ALUSrc     = %b", ALUSrc);
 $display("ImmSrc     = %b", ImmSrc);
 $display("RegWrite   = %b", RegWrite);

$finish;
end
endmodule



