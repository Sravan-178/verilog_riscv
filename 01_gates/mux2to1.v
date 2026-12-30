//module mux2to1(
//input d0,d1,sel,
//output out
//);
// wires internally from the diagram with 2 ANDS 1 NOT and 1 OR
//wire not_sel;
//wire and0_out;
//wire and1_out;
// inverting the sel for the d0 and gate
//not_gate u_not(
//.in(sel),
//.out(not_sel)
//);
//Now AND of these not_sel and d0
//and_gate u_and0(
//.a(d0),
//.b(not_sel),
//.out(and0_out)
//);
//Now And of these d1 and sel
//and_gate u_and1(
//.a(d1),
//.b(sel),
//.out(and1_out)
//);
//assign out=(and0_out | and1_out);
//endmodule

//This is gate level mux design for single bit data lines using gates
//--------------------------------------------------------------------------------

module mux2to1 #(parameter WIDTH = 32)(
input  [WIDTH-1:0] d0,
input  [WIDTH-1:0] d1,
input              sel,
output [WIDTH-1:0] out
);
assign out=(sel)?d1:d0;
endmodule
