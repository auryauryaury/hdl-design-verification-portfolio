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
	wire carry;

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
		.negative(negative),
		.carry(carry)
	);

	task check_alu;
		input [7:0] test_a;
		input [7:0] test_b;
		input [3:0] test_opcode;
		input [7:0] expected_result;
		input expected_zero;
		input expected_negative;
		input expected_carry;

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
				(negative !== expected_negative) ||
				(carry !== expected_carry)
			   ) begin

				// increment error counter
				errors = errors + 1;

				// display failure diagnostic
				$display("FAIL: a=%h b=%h opcode=%h",
						 test_a, test_b, test_opcode);
				$display("	Expected:	result=%h Z=%b N=%b C=%b",
						 expected_result, expected_zero, expected_negative, expected_carry);
				$display("	Actual:		result=%h Z=%b N=%b C=%b",
						 result, zero, negative, carry);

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
		tests = 0;
		errors = 0;

		// 0x05 + 0x03 = 0x08
		check_alu(8'h05, 8'h03, 4'h0,
				  8'h08, 1'b0, 1'b0, 1'b0);

		// 0xFF + 0x01 = 0x00 (unsigned carry)
		check_alu(8'hFF, 8'h01, 4'h0,
				  8'h00, 1'b1, 1'b0, 1'b1);

		// 0x7F + 0x01 = 0x80 (signed overflow)
		check_alu(8'h7F, 8'h01, 4'h0,
				  8'h80, 1'b0, 1'b1, 1'b0);

		// 0xFF + 0xFF = 0xFE (unsigned carry)
		check_alu(8'hFF, 8'hFF, 4'h0,
				  8'hFE, 1'b0, 1'b1, 1'b1);

		// 0x05 - 0x05 = 0x00
		check_alu(8'h05, 8'h05, 4'h1,
				  8'h00, 1'b1, 1'b0, 1'b1);

		// 0x03 - 0x05 = 0xFE (negative result)
		check_alu(8'h03, 8'h05, 4'h1,
				  8'hFE, 1'b0, 1'b1, 1'b0);

		// 0xFF - 0x00 = 0xFF
		check_alu(8'hFF, 8'h00, 4'h1,
				  8'hFF, 1'b0, 1'b1, 1'b1);

		// 0x00 - 0xFF = 0x01 (unsigned carry)
		check_alu(8'h00, 8'hFF, 4'h1,
				  8'h01, 1'b0, 1'b0, 1'b0);

		// 0x00 - 0x00 = 0x00
		check_alu(8'h00, 8'h00, 4'h1,
				  8'h00, 1'b1, 1'b0, 1'b1);

		// 0xAA & 0x55 = 0x00
		check_alu(8'hAA, 8'h55, 4'h2,
				  8'h00, 1'b1, 1'b0, 1'b0);

		// 0xFF & 0xFF = 0xFF
		check_alu(8'hFF, 8'hFF, 4'h2,
				  8'hFF, 1'b0, 1'b1, 1'b0);

		// 0xAA | 0x55 = 0xFF
		check_alu(8'hAA, 8'h55, 4'h3,
				  8'hFF, 1'b0, 1'b1, 1'b0);

		// 0xAA ^ 0xAA = 0x00
		check_alu(8'hAA, 8'hAA, 4'h4,
				  8'h00, 1'b1, 1'b0, 1'b0);

		// 0xAA ^ 0x55 = 0xFF
		check_alu(8'hAA, 8'h55, 4'h4,
				  8'hFF, 1'b0, 1'b1, 1'b0);

		// 0x00 ~ 0x00 = 0xFF
		check_alu(8'h00, 8'h00, 4'h5,
				  8'hFF, 1'b0, 1'b1, 1'b0);

		// 0xFF ~ 0xFF = 0x00
		check_alu(8'hFF, 8'hFF, 4'h5,
				  8'h00, 1'b1, 1'b0, 1'b0);

		// 0x00 ~ 0x00 = 0xFF
		check_alu(8'h00, 8'h00, 4'h5,
				  8'hFF, 1'b0, 1'b1, 1'b0);

		// 0x40 << 1 = 0x80
		check_alu(8'h40, 8'h01, 4'h6,
				  8'h80, 1'b0, 1'b1, 1'b0);

		// 0x80 << 1 = 0x00 (MSB shifted out)
		check_alu(8'h80, 8'h01, 4'h6,
				  8'h00, 1'b1, 1'b0, 1'b1);
		
		// 0xFF << 1 = 0xFE (MSB shifted out)
		check_alu(8'hFF, 8'h01, 4'h6,
				  8'hFE, 1'b0, 1'b1, 1'b1);

		// 0x80 >> 1 = 0x40
		check_alu(8'h80, 8'h01, 4'h7,
				  8'h40, 1'b0, 1'b0, 1'b0);

		// 0x01 >> 1 = 0x00
		check_alu(8'h01, 8'h01, 4'h7,
				  8'h00, 1'b1, 1'b0, 1'b1);

		// 0xFF, 0xFF Default case (opcode 0xF) = 0x00
		check_alu(8'hFF, 8'hFF, 4'hF,
				  8'h00, 1'b1, 1'b0, 1'b0);


		// print verification summary
		$display("\n===============================");
		$display("ALU Verification Summary");
		$display("===============================");
		$display("Total tests: %0d", tests);
		$display("Passed:	%0d", tests - errors);
		$display("Failed:	%0d", errors);
		$write("Result:");
		if (errors == 0) begin
			$display(" PASS");
		end else begin
			$display(" FAIL");
		end
		$display("===============================\n");

		if (errors != 0) begin
			$fatal(1, "ALU verification failed with %0d errors.", errors);
		end else begin
			$finish;
		end
	end

endmodule

`default_nettype wire
