`timescale 1ns/1ps
`default_nettype none

module ripple_adder (
	input wire [3:0] a,
	input wire [3:0] b,
	input wire c_in,
	output wire [3:0] sum,
	output wire c_out
);

	// declare internal carry wires
	wire [2:0] carry;

	// instantiate first full adder
	full_adder fa0 (
		.a(a[0]),
		.b(b[0]),
		.c_in(c_in),
		.sum(sum[0]),
		.c_out(carry[0])
	);
	
	// instantiate second full adder
	full_adder fa1 (
		.a(a[1]),
		.b(b[1]),
		.c_in(carry[0]),
		.sum(sum[1]),
		.c_out(carry[1])
	);
	
	// instantiate third full adder
	full_adder fa2 (
		.a(a[2]),
		.b(b[2]),
		.c_in(carry[1]),
		.sum(sum[2]),
		.c_out(carry[2])
	);
	
	// instantiate fourth full adder
	full_adder fa3 (
		.a(a[3]),
		.b(b[3]),
		.c_in(carry[2]),
		.sum(sum[3]),
		.c_out(c_out)
	);
	
endmodule

`default_nettype wire