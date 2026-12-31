module riscv_single #(parameter WIDTH = 32)(
input clk
);

wire [1:0]       PCSrc;
wire [1:0]       ResultSrc;
wire             PCadderSrc;
wire             MemWrite;
wire [2:0]       ALUControl;
wire             ALUSrc;
wire [2:0]       ImmSrc;
wire             RegWrite;
wire             Zero;
wire [WIDTH-1:0] Instr; 

//datapath 
data_path #(.WIDTH(32)) u_datapath(
.clk(clk),
.PCSrc(PCSrc),
.ResultSrc(ResultSrc),
.PCadderSrc(PCadderSrc),
.MemWrite(MemWrite),
.ALUControl(ALUControl),
.ALUSrc(ALUSrc),
.ImmSrc(ImmSrc),
.RegWrite(RegWrite),
.Zero(Zero),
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
.Instr(Instr)
);
endmodule


