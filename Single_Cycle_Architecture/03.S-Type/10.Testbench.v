`timescale 1ns/1ps


module testbench();

reg clk;
reg rst;

Stype_top inst1(.clk(clk),.rst(rst));

// Clock generation
initial begin
clk = 0;
forever #5 clk = ~clk;
end

// Reset
initial begin
rst = 1;
#10;
rst = 0;
end

// Instruction initialization
initial begin
inst1.dut2.Imem[0] = 32'h00532823; // SW x5, 16(x6)
inst1.dut2.Imem[1] = 32'h00000013; // NOP
inst1.dut2.Imem[2] = 32'h00000013; // NOP
end

// Register initialization
initial begin
wait(rst == 0);
#1;
inst1.dut3.register[5] = 32'd75;
inst1.dut3.register[6] = 32'd24;
end

// Waveform generation
initial begin
$dumpfile("stype_test.vcd");
$dumpvars(0,testbench);
$dumpvars(0,inst1.dut7.D_mem[10]);
end

// Instruction check
initial begin
#12;

$display("----- INSTRUCTION CHECK -----");
$display("PC = %0d",inst1.pc_out);
$display("Instruction = %h",inst1.Instr);
$display("Opcode = %b",inst1.opcode);
$display("Func3 = %b",inst1.func3);
$display("A1 = %0d",inst1.A1);
$display("A2 = %0d",inst1.A2);
$display("ImmSrc = %b",inst1.ImmSrc);
$display("ALUControl = %b",inst1.ALUControl);
$display("RD1 = %0d",inst1.RD1);
$display("RD2 = %0d",inst1.RD2);
$display("ImmExt = %0d",inst1.ImmExt);
$display("ALUResult = %0d",inst1.ALUResult);
$display("MemWrite = %b",inst1.MemWrite);
end

// Memory check
initial begin
#16;

$display("----- MEMORY CHECK -----");
$display("Base Address (x6) = %0d",inst1.dut3.register[6]);
$display("Data (x5) = %0d",inst1.dut3.register[5]);
$display("Expected Memory Address = 40");
$display("Memory Location D_mem[10] = %0d",inst1.dut7.D_mem[10]);

$finish;
end

endmodule

