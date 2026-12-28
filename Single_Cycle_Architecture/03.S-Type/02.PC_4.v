module pc_4(input [31:0] pc_out,output [31:0] pc_next);
assign pc_next=pc_out+4;
endmodule
