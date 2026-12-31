module ALU_decoder #(parameter WIDTH=32)(
input  [1:0] ALUOp,
input  [2:0] funct3,
input        Op_5,
input        funct7_5,
output reg [2:0] ALUControl
);
wire [6:0] signal;
assign signal = {ALUOp,funct3,Op_5,funct7_5} ;

always @(*) begin
casez(signal)
7'b00_???_?? : ALUControl = 3'b000;  // add
7'b01_???_?? : ALUControl = 3'b001;  // subtract
7'b10_000_00 : ALUControl = 3'b000;  // add
7'b10_000_01 : ALUControl = 3'b000;  // add
7'b10_000_10 : ALUControl = 3'b000;  // add
7'b10_000_11 : ALUControl = 3'b001;  // subtract
7'b10_010_?? : ALUControl = 3'b101;  // set less than
7'b10_110_?? : ALUControl = 3'b011;  // or
7'b10_111_?? : ALUControl = 3'b010;  // and
default      : ALUControl = 3'b000;
endcase
end
endmodule


