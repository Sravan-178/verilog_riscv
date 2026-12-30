module reg32(
input rst,clk,en,
input [31:0] d,
output reg [31:0] q
);
always @(posedge clk) begin 
if(rst) 
q<=32'b0;
else if(en)
q<=d;
end
endmodule
