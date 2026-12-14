`timescale 1ns/1ps
`default_nettype none

module full_adder (
	input wire a,
	input wire b,
	input wire c_in,
	output wire sum,
	output wire c_out
);
	
	// declare three internal wires
	wire s1;
	wire c1;
	wire c2;
	
	// instantiate first half adder
	half_adder ha0 (
		.a(a),
		.b(b),
		.sum(s1),
		.c_out(c1)
	);
	
	// instantiate second half adder
	half_adder ha1 (
		.a(s1),
		.b(c_in),
		.sum(sum),
		.c_out(c2)
	);
	
	// combine intermediate carry outputs
	assign c_out = c1 | c2;
	
endmodule

`default_nettype wire