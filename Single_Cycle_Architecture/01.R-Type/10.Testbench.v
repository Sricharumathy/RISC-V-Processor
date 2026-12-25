module testbench();
reg clk;
reg rst;

Rtype_top inst1(.clk(clk),.rst(rst));
initial begin
clk=0;
forever #5 clk=~clk;
end
initial begin
rst=1;
#10;
rst=0;
end
initial begin
inst1.dut2.Imem[0] = 32'h00628233; // ADD x4,x5,x6
inst1.dut2.Imem[1] = 32'h406283B3; // SUB x7,x5,x6
inst1.dut2.Imem[2] = 32'h0062F433; // AND x8,x5,x6
inst1.dut2.Imem[3] = 32'h0062E4B3; // OR  x9,x5,x6
inst1.dut2.Imem[4] = 32'h0062C533; // XOR x10,x5,x6
inst1.dut2.Imem[5] = 32'h0062A5B3; // SLT x11,x5,x6
inst1.dut2.Imem[6] = 32'h0062B633; // SLTU x12,x5,x6
end
initial begin
wait(rst == 0);
inst1.dut3.register[5] = 32'd10;
inst1.dut3.register[6] = 32'd6;
end
initial begin 
$dumpfile("rtype_test.vcd");
$dumpvars(0,testbench);
end
initial begin
#80;
$display("x4  (ADD)  = %0d", inst1.dut3.register[4]);
$display("x7  (SUB)  = %0d", inst1.dut3.register[7]);
$display("x8  (AND)  = %0d", inst1.dut3.register[8]);
$display("x9  (OR)   = %0d", inst1.dut3.register[9]);
$display("x10 (XOR)  = %0d", inst1.dut3.register[10]);
$display("x11 (SLT)  = %0d", inst1.dut3.register[11]);
$display("x12 (SLTU) = %0d", inst1.dut3.register[12]);
$finish;
end
endmodule
