`timescale 1ns/1ps

module full_adder_tb;
	
	// internal signal declarations
	reg a;
	reg b;
	reg c_in;
	
	wire c_out;
	wire sum;
	
	// testbench signal declarations
	integer i;
	integer errors;
	reg [1:0] expected;
	reg [2:0] data;
	
	// DUT instantiation
	full_adder dut (
		.a(a),
		.b(b),
		.c_in(c_in),
		.sum(sum),
		.c_out(c_out)
	);
	
	// test stimulus
	initial begin
		
		// generate waveform file
		$dumpfile("full_adder.vcd");
		$dumpvars(0, full_adder_tb);
		
		// initialize error counter
		errors = 0;
		
		for (i = 0; i < 8; i = i + 1) begin
			
			// assign three data inputs
			data = i[2:0];
			{a, b, c_in} = data;
			
			// calculate expected result
			expected = a + b + c_in;
			
			// wait for outputs to settle
			#10;
			
			// compare actual and expected results
			if ({c_out, sum} !== expected) begin
				// handle failed test
				errors = errors + 1;
				$display("FAIL: data=%b expected=%b actual=%b",
							data, expected, {c_out, sum});
			end
			
		end
		
		// print verification summary
		$display("\n===============================");
		$display("Full Adder Test Results");
		$display("===============================");
		$display("Total tests: %0d", 8);
		$display("Passed:      %0d", 8 - errors);
		$display("Failed:      %0d", errors);
		$write("Result:      ");
		if (errors == 0) begin
			$display("PASS");
		end
		else begin
			$display("FAIL");
		end
		$display("===============================");
		
		$finish;
	end
	
endmodule