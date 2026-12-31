module imm_extend #(parameter WIDTH=32) (
input [WIDTH-1:7] Instr,
input [2:0]       Imm_Src,
output reg [WIDTH-1:0] Imm_Ext
);
always @(*) begin
case(Imm_Src)
3'b000 : Imm_Ext = { {20{Instr[31]}}, Instr[31:20] };      // l-type
3'b001 : Imm_Ext = { {20{Instr[31]}}, Instr[31:25], Instr[11:7] };   // s-type
3'b010 : Imm_Ext = { {20{Instr[31]}}, Instr[7], Instr[30:25], Instr[11:8], 1'b0 }; //b-type
3'b011 : Imm_Ext = { {12{Instr[31]}}, Instr[19:12], Instr[20], Instr[30:21],1'b0}; // Jal
3'b100 : Imm_Ext = { {Instr[31:12]}, {12'd0}}; // u-type
default : Imm_Ext = 32'd0;
endcase
end
endmodule
