module ALU_decoder #(parameter WIDTH=32)(
input  [1:0] ALUOp,
input  [2:0] funct3,
input        Op_5,
input        funct7_5,
output reg [3:0] ALUControl
);
wire [6:0] signal;
assign signal = {ALUOp,funct3,Op_5,funct7_5} ;

always @(*) begin
casez(signal)
7'b00_???_?? : ALUControl = 4'b0010;  // add (F[3]=0, mux d2)
7'b01_???_?? : ALUControl = 4'b1010;  // sub (F[3]=1, mux d2)
7'b10_000_00 : ALUControl = 4'b0010;  // addi
7'b10_000_01 : ALUControl = 4'b0010;  // addi
7'b10_000_10 : ALUControl = 4'b0010;  // add
7'b10_000_11 : ALUControl = 4'b1010;  // sub
7'b10_010_?? : ALUControl = 4'b1011;  // slt / slti (F[3]=1, mux d3)
7'b10_110_?? : ALUControl = 4'b0001;  // or  / ori  (F[3]=0, mux d1)
7'b10_111_?? : ALUControl = 4'b0000;  // and / andi (F[3]=0, mux d0)
7'b10_001_?0 : ALUControl = 4'b0100;  // sll  / slli
7'b10_011_?? : ALUControl = 4'b1101;  // sltu / sltiu
7'b10_100_?? : ALUControl = 4'b0110;  // xor  / xori
7'b10_101_?0 : ALUControl = 4'b0111;  // srl  / srli
7'b10_101_?1 : ALUControl = 4'b1111;  // sra  / srai
default      : ALUControl = 4'b0010;  // default add
endcase
end
endmodule


