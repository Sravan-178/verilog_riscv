module pc #(parameter WIDTH=32)(
input               clk,reset,
input  [WIDTH-1:0]  pc_next,
output reg [WIDTH-1:0]  pc
);
always @(posedge clk) begin
if(reset)
 pc<={WIDTH{1'b0}};
 else	
 pc<=pc_next;
end 
endmodule
