module adder #(parameter WIDTH=32)(
input  [WIDTH-1:0] A,B,
input              C_in,
output [WIDTH-1:0] S,
output             C_out
);
assign {C_out,S}= A + B + C_in;
endmodule

