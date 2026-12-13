// If initialized correctly sets pixel on provided next_addr

module gc9a01_set_pixel #(
	// parameter bit DATA_EN_ENABLE = 1'b1 -- TODO: add DE Mode as in table 9 page 28 in datasheet
	parameter int COLOR_BITS = 12,  // available modes: 12, 16, 18
) (
	input logic clk,
	input logic rst, // rst should be held high until initialization is complete
	input logic [COLOR_BITS-1:0] pixel,
	output logic [7:0] pixel_x, // 240 px
	output logic [7:0] pixel_y, // 240 px
	output logic pixel_changed,
	
	// spi control pins are driven by this module - should be connected after initialization
	input logic spi_ready,
	output logic spi_data,
	output logic spi_valid,

	// additional pin for display
	output logic data_command // 0 when command/1 when data
);

always_ff @(posedge clk or posedge rst) begin
	if (rst) begin
		pixel_x <= '0;
		pixel_y <= '0;
		pixel_changed <= 1'b1; // first pixel should be loaded when de-asserting rst
		
	end else begin
		// TODO: do sth wise here
	end
end
	

endmodule
