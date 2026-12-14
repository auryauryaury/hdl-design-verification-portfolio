`timescale 1ns/1ps

module ripple_adder_tb;

	// internal signal declarations
	reg [3:0] a;
	reg [3:0] b;
	reg c_in;
	
	wire c_out;
	wire [3:0] sum;
	
	// testbench signal declarations
	integer i;
	integer errors;
	reg [4:0] expected;
	reg [8:0] data;
	
	// DUT instantiation
	ripple_adder dut (
		.a(a),
		.b(b),
		.c_in(c_in),
		.sum(sum),
		.c_out(c_out)
	);
	
	// test stimulus
	initial begin
	
		// generate waveform file
		$dumpfile("ripple_adder.vcd");
		$dumpvars(0, ripple_adder_tb);
		
		// initialize error counter
		errors = 0;
		
		for (i = 0; i < 512; i = i + 1) begin
			
			// assign data inputs
			data = i[8:0];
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
		$display("Ripple Adder Test Results");
		$display("===============================");
		$display("Total tests: %0d", 512);
		$display("Passed:      %0d", 512 - errors);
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
		