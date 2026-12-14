`timescale 1ns/1ps
`default_nettype none

module half_adder (
	input wire a,
	input wire b,
	output wire sum,
	output wire c_out
);

	assign sum = a ^ b;
	assign c_out = a & b;
	
endmodule

`default_nettype wire
