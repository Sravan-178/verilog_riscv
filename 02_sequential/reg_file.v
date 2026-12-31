module reg_file #(parameter WIDTH=32)(
input        clk,          // clock
input        we,           //write enable
input  [4:0]  rs1,rs2,rd,  // the 5 bit addresses to read from and rd is address to write into 
input  [WIDTH-1:0] wd,          // the 32 bit data to be written if it exists and we (write enable is enabled)
output [WIDTH-1:0] rd1,rd2      // two 32 bit register to write the data we read from the two rs1 and rs2 addresses
);
// thirty-two 32-bit registers
reg [WIDTH-1:0] regs [0:31];
//Writing the given 32 bit wd data into the given 5-bit rd address 
always @(posedge clk) begin
if(we && (rd!=5'b0))
regs[rd]<=wd;
end
//############Never put the reading thing inside clock cycle as cpu needs the read data instantly#####################
// reading the data from 5-bit rs1 and rs2 address and storing them into rd1 and rd2 32-bit registers
assign rd1=(rs1==5'b0)?32'b0:regs[rs1];
assign rd2=(rs2==5'b0)?32'b0:regs[rs2];
endmodule



