module alu #(parameter WIDTH=32)(
input [WIDTH-1:0] A,B,
input [2:0] F,
output [WIDTH-1:0] Y,
output       C_out,
output       Zero
);
wire [WIDTH-1:0] BB;
wire [WIDTH-1:0] AandBB;
wire [WIDTH-1:0] AorBB;
wire [WIDTH-1:0] S_out;
wire [WIDTH-1:0] zero_extended_S;
// Getting BB output either B or B_bar from the F[2] 
mux2to1 #(.WIDTH(32)) u_mux2to1(
.d0(B),
.d1(~B),
.sel(F[2]),
.out(BB)
);
assign AandBB= A & BB;
assign AorBB= A | BB;

adder #(.WIDTH(32)) u_adder(
.A(A),
.B(BB),
.C_in(F[2]),
.S(S_out),
.C_out(C_out)
);

assign zero_extended_S={31'b0,S_out[31]};

mux4to1 #(.WIDTH(32)) u_mux4to1(
.d0(AandBB),
.d1(AorBB),
.d2(S_out),
.d3(zero_extended_S),
.sel(F[1:0]),
.out(Y)
);
assign Zero = (Y == 32'b0);
endmodule



 


