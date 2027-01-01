module riscv_single #(parameter WIDTH = 32)(
input clk,reset
);

wire [1:0]       PCSrc;	
wire [1:0]       ResultSrc;
wire             PCadderSrc;
wire             MemWrite;
wire [3:0]       ALUControl;
wire             ALUSrc;
wire [2:0]       ImmSrc;
wire             RegWrite;
wire             Zero;
wire             LT;
wire             LTU;
wire [WIDTH-1:0] Instr; 

//datapath 
data_path #(.WIDTH(32)) u_datapath(
.clk(clk),
.reset(reset),
.PCSrc(PCSrc),
.ResultSrc(ResultSrc),
.PCadderSrc(PCadderSrc),
.MemWrite(MemWrite),
.ALUControl(ALUControl),
.ALUSrc(ALUSrc),
.ImmSrc(ImmSrc),
.RegWrite(RegWrite),
.Zero(Zero),
.LT(LT),
.LTU(LTU),
.Instr(Instr)
);

controller #(.WIDTH(32)) u_controller(
.PCSrc(PCSrc),
.ResultSrc(ResultSrc),
.PCadderSrc(PCadderSrc),
.MemWrite(MemWrite),
.ALUControl(ALUControl),
.ALUSrc(ALUSrc),
.ImmSrc(ImmSrc),
.RegWrite(RegWrite),
.Zero(Zero),
.LT(LT),
.LTU(LTU),
.Instr(Instr)
);
endmodule


