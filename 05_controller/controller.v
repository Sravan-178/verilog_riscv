module controller #(parameter WIDTH=32)(
input [WIDTH-1:0] Instr,
input             Zero,LT,LTU,

output [1:0]      PCSrc,
output            PCadderSrc,
output            RegWrite,
output [2:0]      ImmSrc,
output            ALUSrc,
output            MemWrite,
output  [1:0]     ResultSrc,
output  [3:0]     ALUControl
);

wire Branch;
wire [1:0] ALUOp;
wire Jump;
wire Jalr;
reg BranchTaken;

//Main decoder
main_decoder #(.WIDTH(32)) u_main_decoder(
.Op(Instr[6:0]),
.RegWrite(RegWrite),
.ImmSrc(ImmSrc),
.ALUSrc(ALUSrc),
.MemWrite(MemWrite),
.ResultSrc(ResultSrc),
.PCadderSrc(PCadderSrc),
.Branch(Branch),
.ALUOp(ALUOp),
.Jump(Jump),
.Jalr(Jalr)
);

//ALU decoder
ALU_decoder #(.WIDTH(32)) u_ALU_decoder(
.ALUOp(ALUOp),
.funct3(Instr[14:12]),
.Op_5(Instr[5]),
.funct7_5(Instr[30]),
.ALUControl(ALUControl)
);

always @(*) begin
case(Instr[14:12])
3'b000 : BranchTaken = Zero;   // beq
3'b001 : BranchTaken = ~Zero;  // bne
3'b100 : BranchTaken = LT;     // blt
3'b101 : BranchTaken = ~LT;    // bge
3'b110 : BranchTaken = LTU;    //bltu
3'b111 : BranchTaken = ~LTU;   //bgeu
default: BranchTaken  = 1'b0;
endcase
end 

assign PCSrc[0] = BranchTaken & Branch | Jump;
assign PCSrc[1] = Jalr;

endmodule


