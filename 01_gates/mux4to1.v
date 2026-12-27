module mux4to1(
input d0,d1,d2,d3,
input [1:0] sel,
output out
);
wire mux01_out;
wire mux23_out;
wire mux_out;
//MUX d0 and d1 with sel[0]
mux2to1 u1(
.d0(d0),
.d1(d1),
.sel(sel[0]),
.out(mux01_out)
);
mux2to1 u2(
.d0(d2),
.d1(d3),
.sel(sel[0]),
.out(mux23_out)
);
mux2to1 u3(
.d0(mux01_out),
.d1(mux23_out),
.sel(sel[1]),
.out(mux_out)
);
assign out=mux_out;
endmodule

