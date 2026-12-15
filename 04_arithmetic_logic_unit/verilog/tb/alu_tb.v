`timescale 1ns/1ps
`default_nettype none

module alu_tb;

	// declare DUT input and output signals

	// declare verification variables

	// instantiate DUT

	task check_alu;
		input [7:0] test_a;
		input [7:0] test_b;
		input [3:0] test_opcode;
		input [7:0] expected_result;
		input expected_zero;
		input expected_negative;

		begin

			// implement reusable test procedure

		end
	endtask

	initial begin

		// configure waveform generation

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
