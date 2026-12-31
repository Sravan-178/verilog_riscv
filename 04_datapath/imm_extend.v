module imm_extend #(parameter WIDTH=32) (
input [WIDTH-1:7] Instr,
input [1:0]       Imm_Src,
output reg [WIDTH-1:0] Imm_Ext
);
always @(*) begin
case(Imm_Src)
2'b00 : Imm_Ext = { {20{Instr[31]}}, Instr[31:20] };
2'b01 : Imm_Ext = { {20{Instr[31]}}, Instr[31:25], Instr[11:7] };
2'b10 : Imm_Ext = { {20{Instr[31]}}, Instr[7], Instr[30:25], Instr[11:8], 1'b0 };
default : Imm_Ext = 32'd0;
endcase
end
endmodule
