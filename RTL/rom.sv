module rom #(
    parameter DATA_WIDTH = 8,
    parameter MEM_CELLS = 1024
)(
    input logic clk,
    input logic [$clog2(MEM_CELLS)-1:0] addr,
    output logic [DATA_WIDTH-1:0] dout
);

(* romstyle="M9K" *) logic [DATA_WIDTH-1:0] rom_data [MEM_CELLS];

initial begin
	$readmemh("memory.hex", rom_data);
end

always_ff @(posedge clk) begin                                        
    dout <= rom_data[addr];                                    
end 

endmodule
