module sr_latch(
input set,reset,
output Q,Q_bar
);
//First nor
nor_gate u1(
.a(reset),
.b(Q_bar),
.out(Q)
);
//Seconf nor
nor_gate u2(
.a(set),
.b(Q),
.out(Q_bar)
);
endmodule
