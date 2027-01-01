module mux8to1 #(parameter WIDTH = 32) (
input  [WIDTH-1:0] d0,d1,d2,d3,d4,d5,d6,d7,
input  [2:0]       sel,
output [WIDTH-1:0] out
);
wire [WIDTH-1:0] mux_0_3_out;
wire [WIDTH-1:0] mux_4_7_out;

mux4to1 #(.WIDTH(32)) u_mux4to1_1(
.d0(d0),
.d1(d1),
.d2(d2),
.d3(d3),
.sel(sel[1:0]),
.out(mux_0_3_out)
);

mux4to1 #(.WIDTH(32)) u_mux4to1_2(
.d0(d4),
.d1(d5),
.d2(d6),
.d3(d7),
.sel(sel[1:0]),
.out(mux_4_7_out)
);

mux2to1 #(.WIDTH(32)) u_mux2to1_end(
.d0(mux_0_3_out),
.d1(mux_4_7_out),
.sel(sel[2]),
.out(out)
);
endmodule