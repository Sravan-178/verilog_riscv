module data_path #(parameter WIDTH=32)(

input       clk,reset,
input [1:0] PCSrc,
input [1:0] ResultSrc,
input       PCadderSrc,
input       MemWrite,
input [3:0] ALUControl,
input       ALUSrc,
input [2:0] ImmSrc,
input       RegWrite,
output      Zero,
output      LT,LTU,
output [WIDTH-1:0] Instr     

);
wire [WIDTH-1:0] PCNext;
wire [WIDTH-1:0] PC;
wire [WIDTH-1:0] PCPlus4;
wire [WIDTH-1:0] SrcA;
wire [WIDTH-1:0] WriteData;
wire [WIDTH-1:0] ImmExt;
wire [WIDTH-1:0] SrcB;
wire [WIDTH-1:0] ALUResult;
wire [WIDTH-1:0] ReadData;
wire [WIDTH-1:0] PCTarget;
wire [WIDTH-1:0] Result;
wire [WIDTH-1:0] PCadder_out;

//Mux before PC
mux4to1 #(.WIDTH(32)) u_muxbefPC(
.d0(PCPlus4),
.d1(PCTarget),
.d2({ALUResult[31:1], 1'b0}),
.d3(32'd0),
.sel(PCSrc),
.out(PCNext)
);

//PC
pc #(.WIDTH(32)) u_PC(
.clk(clk),
.reset(reset),
.pc_next(PCNext),
.pc(PC)
);

//PCPlus4 Adder
adder #(.WIDTH(32)) u_PCPlus4_Adder(
.A(PC),
.B(32'd4),
.C_in(1'b0),
.C_out(),
.S(PCPlus4)
);

//Instr_Mem
Instr_mem #(.WIDTH(32)) u_Instr_mem(
.PC(PC),
.Instr(Instr)
);

//Imm_extender
imm_extend #(.WIDTH(32)) u_Imm_ext(
.Instr(Instr[WIDTH-1:7]),
.Imm_Src(ImmSrc),
.Imm_Ext(ImmExt)
);

//Reg file
reg_file #(.WIDTH(32)) u_Reg_file(
.clk(clk),
.we(RegWrite),
.rs1(Instr[19:15]),
.rs2(Instr[24:20]),
.rd(Instr[11:7]),
.wd(Result),
.rd1(SrcA),
.rd2(WriteData)
);

//Mux before ALU for SrcB
mux2to1 #(.WIDTH(32)) u_mux_SrcB(
.d0(WriteData),
.d1(ImmExt),
.sel(ALUSrc),
.out(SrcB)
);

//ALU
alu #(.WIDTH(32)) u_alu(
.A(SrcA),
.B(SrcB),
.F(ALUControl),
.Zero(Zero),
.LT(LT),
.LTU(LTU),
.Y(ALUResult)
);

//Adder of PCTarget
adder #(.WIDTH(32)) u_PCTarget_Adder(
.A(PC),
.B(ImmExt),
.C_in(1'b0),
.C_out(),
.S(PCTarget)
);

//Data_mem
data_mem #(.WIDTH(32)) u_data_mem(
.clk(clk),
.we(MemWrite),
.funct3(Instr[14:12]),
.A(ALUResult),
.WD(WriteData),
.RD(ReadData)
);


//Mux for PCadder PCPlus4 or PCTarget
mux2to1 #(.WIDTH(32)) u_PCadder_mux2to1(
.d0(PCPlus4),
.d1(PCTarget),
.sel(PCadderSrc),
.out(PCadder_out)
);

//Mux after Data_mem
mux4to1 #(.WIDTH(32)) u_mux_result(
.d0(ALUResult),
.d1(ReadData),
.d2(PCadder_out),
.d3(ImmExt),
.sel(ResultSrc),
.out(Result)
);

endmodule





