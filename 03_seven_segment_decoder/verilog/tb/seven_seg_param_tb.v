`timescale 1ns/1ps

module seven_seg_param_tb;

	// external definitions
	reg [3:0] data;
	wire [6:0] seg_high;
	wire [6:0] seg_low;

	// internal definitions
	integer i;
	integer errors_high;
	integer errors_low;
	reg [6:0] expected [0:15];
	
	// DUT instantiation
	seven_seg #(.ACTIVE_LOW(1'b0)) dut_high (
		.data(data),
		.seg(seg_high)
	);
	
	seven_seg #(.ACTIVE_LOW(1'b1)) dut_low (
		.data(data),
		.seg(seg_low)
	);
	
	initial begin
		
		// configure waveform generation
		$dumpfile("seven_seg.vcd");
		$dumpvars(0, seven_seg_param_tb);
		
		// initialize error counter
		errors_high = 0;
		errors_low = 0;
		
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
			if (seg_high !== expected[data]) begin
				// handle failed test
				errors_high = errors_high + 1;
				$display("FAIL: data=%h expected=%b actual=%b",
					data, expected[data], seg_high);
			end
			
			// compare output against lookup table
			if (seg_low !== ~expected[data]) begin
				// handle failed test
				errors_low = errors_low + 1;
				$display("FAIL: data=%h expected=%b actual=%b",
					data, expected[data], seg_low);
			end
			
		end
		
		// print verification summary
		$display("\n===============================");
		$display("Parameterized Seven-Segment Test");
		$display("===============================");
		$display("\nActive-High Configuation");
		$display("Total tests: %0d", 16);
		$display("Passed:      %0d", 16 - errors_high);
		$display("Failed:      %0d", errors_high);
		$display("\nActive-Low Configuation");
		$display("Total tests: %0d", 16);
		$display("Passed:      %0d", 16 - errors_low);
		$display("Failed:      %0d", errors_low);
		$display("\n===============================");
		$display("Total tests: %0d", 32);
		$display("Passed:      %0d", 32 - errors_high - errors_low);
		$display("Failed:      %0d", errors_high + errors_low);
		$write("Result:      ");
		if ((errors_high + errors_low) == 0) begin
			$display("PASS");
		end
		else begin
			$display("FAIL");
		end
		$display("===============================");
		
		$finish;
	end

endmodule
	
