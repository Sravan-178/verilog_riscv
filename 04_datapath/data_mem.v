module data_mem #(parameter WIDTH=32)(
input              clk,we,
input  [WIDTH-1:0] A,WD,
output [WIDTH-1:0] RD
);
reg [WIDTH-1:0] Data_RAM [0:63];
assign RD = Data_RAM [A[7:2]];
always @(posedge clk) begin
if(we)
Data_RAM[A[7:2]]<=WD;
end 
endmodule