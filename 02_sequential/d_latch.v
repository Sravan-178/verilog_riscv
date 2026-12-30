module d_latch(
input d,en,
output Q,Q_bar
);
wire d_not;
wire not_and;
wire d_and;
//Invert D
not_gate u1_dnot(
.in(d),
.out(d_not)
);
//D_not and
and_gate dnot_and(
.a(d_not),
.b(en),
.out(not_and)
);
//d and
and_gate ud_and(
.a(d),
.b(en),
.out(d_and)
);
sr_latch u_latch(
.reset(not_and),
.set(d_and),
.Q(Q),
.Q_bar(Q_bar)
);
endmodule


