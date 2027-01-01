module alu #(parameter WIDTH=32)(
input [WIDTH-1:0] A,B,
input [3:0] F,
output [WIDTH-1:0] Y,
output       C_out,
output       Zero,
output       LT,
output       LTU

);
wire [WIDTH-1:0] BB;               // 0 for B and 1 for ~B
wire [WIDTH-1:0] AandBB;           // 0-000
wire [WIDTH-1:0] AorBB;            // 1-001
wire [WIDTH-1:0] S_out;            // 2-010
wire [WIDTH-1:0] zero_extended_S;  // 3-011
wire [WIDTH-1:0] sll_out;          // 4-100 A << B[4:0]
wire [WIDTH-1:0] sltu_out;         // 5-101 {{(WIDTH-1){1'b0}}, (A < B)}
wire [WIDTH-1:0] xor_out;          // 6-110 A^ B
wire [WIDTH-1:0] sr_out;           // 7-111 F[3] ? ($signed(A) >>> B[4:0])
wire [WIDTH-1:0] srl_out;
wire [WIDTH-1:0] sra_out;

// Getting BB output either B or B_bar from the F[3] 
mux2to1 #(.WIDTH(32)) u_mux2to1(
.d0(B),
.d1(~B),
.sel(F[3]),
.out(BB)
);
assign AandBB= A & BB;
assign AorBB= A | BB;
assign sll_out = A << B[4:0];
assign sltu_out = {31'b0, (A < B)};
assign xor_out = A ^ B;
assign srl_out = A >> B[4:0];
assign sra_out = $signed(A) >>> B[4:0];
assign sr_out  = F[3] ? sra_out : srl_out; 

adder #(.WIDTH(32)) u_adder(
.A(A),
.B(BB),
.C_in(F[3]),
.S(S_out),
.C_out(C_out)
);

assign Zero = (Y == 32'b0);
assign LT = ($signed(A)<$signed(B));
assign LTU = sltu_out[0];
assign zero_extended_S={31'b0,LT};

mux8to1 #(.WIDTH(32)) u_mux8to1(
.d0(AandBB),
.d1(AorBB),
.d2(S_out),
.d3(zero_extended_S),
.d4(sll_out),
.d5(sltu_out),
.d6(xor_out),
.d7(sr_out),
.sel(F[2:0]),
.out(Y)
);

endmodule



 


