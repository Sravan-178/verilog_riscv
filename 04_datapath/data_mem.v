module data_mem #(parameter WIDTH=32)(
input              clk,we,
input  [2:0]       funct3,
input  [WIDTH-1:0] A,WD,
output reg [WIDTH-1:0] RD
);
reg [WIDTH-1:0] Data_RAM [0:63];
always @(*) begin
case(funct3)
3'b010 : RD = Data_RAM [A[7:2]];  // lw
3'b000 : case(A[1:0])     // lb
          2'b00 : RD = {{24{Data_RAM[A[7:2]][7]}},{Data_RAM[A[7:2]][7:0]}};
			 2'b01 : RD = {{24{Data_RAM[A[7:2]][15]}},{Data_RAM[A[7:2]][15:8]}};
			 2'b10 : RD = {{24{Data_RAM[A[7:2]][23]}},{Data_RAM[A[7:2]][23:16]}};
			 2'b11 : RD = {{24{Data_RAM[A[7:2]][31]}},{Data_RAM[A[7:2]][31:24]}};
			 default : RD = {{24{Data_RAM[A[7:2]][7]}},{Data_RAM[A[7:2]][7:0]}};
			 endcase
3'b001 :  case(A[1])       // lh
           1'b0 : RD = {{16{Data_RAM[A[7:2]][15]}},{Data_RAM[A[7:2]][15:0]}};
			  1'b1 : RD = {{16{Data_RAM[A[7:2]][31]}},{Data_RAM[A[7:2]][31:16]}};
			  default : RD = {{16{Data_RAM[A[7:2]][15]}},{Data_RAM[A[7:2]][15:0]}};
			  endcase
3'b100 : case(A[1:0])     // lbu
          2'b00 : RD = {{24'd0},{Data_RAM[A[7:2]][7:0]}};
			 2'b01 : RD = {{24'd0},{Data_RAM[A[7:2]][15:8]}};
			 2'b10 : RD = {{24'd0},{Data_RAM[A[7:2]][23:16]}};
			 2'b11 : RD = {{24'd0},{Data_RAM[A[7:2]][31:24]}};
			 default : RD = {{24'd0},{Data_RAM[A[7:2]][7:0]}};
			 endcase
3'b101 : case(A[1])       // lhu
           1'b0 : RD = {{16'd0},{Data_RAM[A[7:2]][15:0]}};
			  1'b1 : RD = {{16'd0},{Data_RAM[A[7:2]][31:16]}};
			  default : RD = {{16'd0},{Data_RAM[A[7:2]][15:0]}};
			  endcase
default : RD = Data_RAM [A[7:2]];
endcase
end
 
always @(posedge clk) begin
if(we)
case(funct3)
3'b010 : Data_RAM[A[7:2]]<=WD;  // sw
3'b000 : case(A[1:0])           // sb
          2'b00 : Data_RAM[A[7:2]][7:0] <= WD[7:0];
			 2'b01 : Data_RAM[A[7:2]][15:8] <= WD[7:0];
			 2'b10 : Data_RAM[A[7:2]][23:16] <= WD[7:0];
			 2'b11 : Data_RAM[A[7:2]][31:24] <= WD[7:0];
			 default : Data_RAM[A[7:2]][7:0] <= WD[7:0];
			 endcase               // sh
3'b001: case(A[1])
         1'b0 : Data_RAM[A[7:2]][15:0] <= WD[15:0];
			1'b1 : Data_RAM[A[7:2]][31:16] <= WD[15:0];
			default : Data_RAM[A[7:2]][15:0] <= WD[15:0];
			endcase
default: Data_RAM[A[7:2]] <= WD;
endcase
end 
endmodule