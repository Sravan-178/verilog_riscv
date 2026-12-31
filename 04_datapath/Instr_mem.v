module Instr_mem #(parameter WIDTH=32)(
input   [WIDTH-1:0] PC,
output  [WIDTH-1:0] Instr
);
reg [WIDTH-1:0] Instr_RAM [0:63];
assign Instr=Instr_RAM [PC[7:2]];
initial begin
    $readmemh("../04_datapath/program.mem",Instr_RAM);
end
endmodule
