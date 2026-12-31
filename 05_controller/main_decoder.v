module main_decoder #(parameter WIDTH=32)(

input [6:0]       Op,
output            RegWrite,
output [2:0]      ImmSrc,
output            ALUSrc,
output            MemWrite,
output [1:0]      ResultSrc,
output            PCadderSrc,
output            Branch,
output [1:0]      ALUOp,
output            Jump,
output            Jalr

);

reg [13:0] controls;
assign {RegWrite,ImmSrc,ALUSrc,MemWrite,ResultSrc,PCadderSrc,Branch,ALUOp,Jump,Jalr}=controls;

always @(*) begin
case(Op)
7'b0000011: controls = 14'b1_000_1_0_01_x_0_00_0_0;  // l-type
7'b0100011: controls = 14'b0_001_1_1_xx_x_0_00_0_0;  // S-type
7'b0110011: controls = 14'b1_xxx_0_0_00_x_0_10_0_0;  // R-type
7'b1100011: controls = 14'b0_010_0_0_xx_x_1_01_0_0;  // B-type
7'b0010011: controls = 14'b1_000_1_0_00_x_0_10_0_0;  // i-type
7'b1101111: controls = 14'b1_011_x_0_10_0_0_xx_1_0;  // jal
7'b1100111: controls = 14'b1_000_1_0_10_0_0_00_0_1;  // jalr
7'b0110111: controls = 14'b1_100_x_0_11_x_0_xx_0_0;  // lui
7'b0010111: controls = 14'b1_100_x_0_10_1_0_xx_0_0;  // auipc
default   : controls = 14'b0_000_0_0_00_0_0_00_0_0;  // 
endcase
end
endmodule


