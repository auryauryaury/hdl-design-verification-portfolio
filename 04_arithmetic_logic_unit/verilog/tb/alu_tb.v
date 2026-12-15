`timescale 1ns/1ps
`default_nettype none

module alu_tb;

	// declare DUT input and output signals
	reg [7:0] a;
	reg [7:0] b;
	reg [3:0] opcode;
	wire [7:0] result;
	wire zero;
	wire negative;

	// declare verification variables
	integer tests;
	integer errors;

	// instantiate DUT
	alu dut (
		.a(a),
		.b(b),
		.opcode(opcode),
		.result(result),
		.zero(zero),
		.negative(negative)
	);

	task check_alu;
		input [7:0] test_a;
		input [7:0] test_b;
		input [3:0] test_opcode;
		input [7:0] expected_result;
		input expected_zero;
		input expected_negative;

		begin

			// assign DUT inputs
			a = test_a;
			b = test_b;
			opcode = test_opcode;

			// wait 10 ns
			#10;

			// compare all three outputs
			if ((result !== expected_result) ||
				(zero !== expected_zero) ||
				(negative !== expected_negative)
			   ) begin

				// increment error counter
				errors = errors + 1;

				// display failure diagnostic
				$display("FAIL: a=%h b=%h opcode=%h",
						 test_a, test_b, test_opcode);
				$display("	Expected:	result=%h Z=%b N=%b",
						 expected_result, expected_zero, expected_negative);
				$display(" Actual:		result=%h Z=&b N=%b",
						 result, zero, negative);

			end

			// increment test counter
			tests = tests + 1;

		end
	endtask

	initial begin

		// configure waveform generation
		$dumpfile("alu.vcd");
		$dumpvars(0, alu_tb);

		// initialize counters

		// execute targeted test cases
		check_alu(8'h05, 8'h03, 4'h0,
				  8'h08, 1'b0, 1'b0);

		// remaining 15 test cases

		// print verification summary

		$finish;
	end

endmodule

`default_nettype wire
