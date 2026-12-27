module nand_gate(

input a,b, // input ports a and b
output out // output port
);
assign out=~(a & b); // just the main assignment of the and operation between a and b with an & operater to out with the inversion
endmodule