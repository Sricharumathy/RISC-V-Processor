

module testbench();

reg clk;
reg rst;

Itype_top inst1(.clk(clk), .rst(rst));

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

// Instruction Memory initialization
initial begin

inst1.dut2.Imem[0] = 32'h00E30293; // ADDI  x5, x6, 14
inst1.dut2.Imem[1] = 32'h00E37393; // ANDI  x7, x6, 14
inst1.dut2.Imem[2] = 32'h00E36413; // ORI   x8, x6, 14
inst1.dut2.Imem[3] = 32'h00E34493; // XORI  x9, x6, 14
inst1.dut2.Imem[4] = 32'h00E32513; // SLTI  x10, x6, 14
inst1.dut2.Imem[5] = 32'h00E33593; // SLTIU x11, x6, 14

end

// Register initialization
initial begin
wait(rst == 0);

inst1.dut3.register[6] = 32'd20;

end

// Waveform
initial begin
$dumpfile("itype_test.vcd");
$dumpvars(0,testbench);
end

// Display results
initial begin

#66;

$display("x5  (ADDI)  = %0d", inst1.dut3.register[5]);
$display("x7  (ANDI)  = %0d", inst1.dut3.register[7]);
$display("x8  (ORI)   = %0d", inst1.dut3.register[8]);
$display("x9  (XORI)  = %0d", inst1.dut3.register[9]);
$display("x10 (SLTI)  = %0d", inst1.dut3.register[10]);
$display("x11 (SLTIU) = %0d", inst1.dut3.register[11]);

$finish;

end

endmodule

