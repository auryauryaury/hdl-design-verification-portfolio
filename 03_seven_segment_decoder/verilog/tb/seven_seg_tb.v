`timescale 1ns/1ps

module seven_seg_tb;

	// external definitions
	reg [3:0] data;
	wire [6:0] seg;

	// internal definitions
	integer i;
	integer errors;
	reg [6:0] expected [0:15];
	
	// DUT instantiation
	seven_seg dut (
		.data(data),
		.seg(seg)
	);
	
	initial begin
		
		// configure waveform generation
		$dumpfile("seven_seg.vcd");
		$dumpvars(0, seven_seg_tb);
		
		// initialize error counter
		errors = 0;
		
		// initialize expected output lookup table
		expected[0] = 7'h7E;
		expected[1] = 7'h30;
		expected[2] = 7'h6D;
		expected[3] = 7'h79;
		expected[4] = 7'h33;
		expected[5] = 7'h5B;
		expected[6] = 7'h5F;
		expected[7] = 7'h70;
		expected[8] = 7'h7F;
		expected[9] = 7'h7B;
		expected[10] = 7'h77;
		expected[11] = 7'h1F;
		expected[12] = 7'h4E;
		expected[13] = 7'h3D;
		expected[14] = 7'h4F;
		expected[15] = 7'h47;
		
		for (i = 0; i < 16; i = i + 1) begin
			
			// assign input
			data = i[3:0];
			
			// wait for output to settle
			#10;
			
			// compare output against lookup table
			if (seg !== expected[data]) begin
				// handle failed test
				errors = errors + 1;
				$display("FAIL: data=%h expected=%b actual=%b",
					data, expected[data], seg);
			end
			
		end
		
		// print verification summary
		$display("\n===============================");
		$display("Seven-Segment Display Test Results");
		$display("===============================");
		$display("Total tests: %0d", 16);
		$display("Passed:      %0d", 16 - errors);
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
	
