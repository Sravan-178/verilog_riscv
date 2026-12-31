module controller #(parameter WIDTH=32)(
input [WIDTH-1:0] Instr,
input             Zero,

output            PCSrc,
output            RegWrite,
output [1:0]      ImmSrc,
output            ALUSrc,
output            MemWrite,
output            ResultSrc,
output  [2:0]     ALUControl
);

wire Branch;
wire [1:0] ALUOp;

//Main decoder
main_decoder #(.WIDTH(32)) u_main_decoder(
.Op(Instr[6:0]),
.RegWrite(RegWrite),
.ImmSrc(ImmSrc),
.ALUSrc(ALUSrc),
.MemWrite(MemWrite),
.ResultSrc(ResultSrc),
.Branch(Branch),
.ALUOp(ALUOp)
);

//ALU decoder
ALU_decoder #(.WIDTH(32)) u_ALU_decoder(
.ALUOp(ALUOp),
.funct3(Instr[14:12]),
.Op_5(Instr[5]),
.funct7_5(Instr[30]),
.ALUControl(ALUControl)
);

assign PCSrc = Zero & Branch;
endmodule


