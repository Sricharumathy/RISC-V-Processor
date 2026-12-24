module tb_data_memory();
reg clk,WE;
reg [31:0] A;
reg [31:0] WD;
wire [31:0] RD;

data_memory dut(clk,WE,A,WD,RD);
initial begin
clk=0;
forever #5 clk=~clk;
end

initial begin
WE=0;
A=0;
WD=0;

#10;
A=32'd8;
WD=32'h12345678;
WE=1;
#10;
WE=0;
#5;
$display("Read Data=%h",RD);
WD=32'hFFFFAAAA;
#10;
$display("Read Data = %h", RD);
WE=1;
#10;
$display("Read Data = %h", RD);
$finish;
end
endmodule

