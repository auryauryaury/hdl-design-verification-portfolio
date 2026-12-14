`timescale 1ns/1ps
`default_nettype none

module seven_seg #(
	parameter ACTIVE_LOW = 1'b0
)(	
	input wire [3:0] data,
	output wire [6:0] seg
);

	// declare intermediate seven-bit variable
	reg [6:0] seg_raw;

	always @(*) begin
		case (data)
			
			// implement all 16 hexadecimal cases
			4'h0: seg_raw = 7'b1111110;
			4'h1: seg_raw = 7'b0110000;
			4'h2: seg_raw = 7'b1101101;
			4'h3: seg_raw = 7'b1111001;
			4'h4: seg_raw = 7'b0110011;
			4'h5: seg_raw = 7'b1011011;
			4'h6: seg_raw = 7'b1011111;
			4'h7: seg_raw = 7'b1110000;
			4'h8: seg_raw = 7'b1111111;
			4'h9: seg_raw = 7'b1111011;
			4'hA: seg_raw = 7'b1110111;
			4'hB: seg_raw = 7'b0011111;
			4'hC: seg_raw = 7'b1001110;
			4'hD: seg_raw = 7'b0111101;
			4'hE: seg_raw = 7'b1001111;
			4'hF: seg_raw = 7'b1000111;
			
			// default case: turn off all segments
			default: seg_raw = 7'b0000000;
		endcase
	end
	
	// conditionally invert seg_raw based on ACTIVE_LOW
	assign seg = ACTIVE_LOW ? ~seg_raw : seg_raw;
	
endmodule

`default_nettype wire
