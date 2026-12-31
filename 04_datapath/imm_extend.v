module imm_extend #(parameter WIDTH=32) (
input [WIDTH-1:7] Instr,
input [1:0]       Imm_Src,
output [WIDTH-1:0] Imm_Ext
);
assign Imm_Ext={{20{Instr[31]}},Instr[31:20]};
endmodule
