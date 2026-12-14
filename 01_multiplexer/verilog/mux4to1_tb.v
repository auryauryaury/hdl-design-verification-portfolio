`timescale 1ns/1ps

module mux4to1_tb2;

	// internal signal declarations
	reg d0;
	reg d1;
	reg d2;
	reg d3;
	reg [1:0] sel;
	wire y;
	
	// testbench signal declarations
	integer i;
	integer j;
	integer errors;
	reg expected;
	reg [3:0] data;
	
	// DUT instantiation
	mux4to1 dut (
		.d0(d0),
		.d1(d1),
		.d2(d2),
		.d3(d3),
		.sel(sel),
		.y(y)
	);
	
	// Test stimulus
	initial begin
		
		// generate waveform file
		$dumpfile("mux4to1.vcd");			// $dumpfile() establishes the name of the waveform file
		$dumpvars(0, mux4to1_tb2);			// $dumpvars() specifies which signals to record
		
		// initialize error counter
		errors = 0;
		
		for (i = 0; i < 16; i = i + 1) begin
			
			// assign the four data inputs
			data = i[3:0];
			{d3, d2, d1, d0} = data;
			
			for (j = 0; j < 4; j = j + 1) begin
			
				// assign selection signal
				sel = j[1:0];
				
				// calculate expected output
				expected = data[sel];
				
				// wait 10 ns for output to settle
				#10;
				
				// compare actual and expected output
				if (y !== expected) begin
					errors = errors + 1;
					$display("FAIL: data=%b sel=%b expected=%b actual=%b",
								data, sel, expected, y);
				end
				
			end
			
		end
		
		// print final verification summary
		$display("\n===============================");
		$display("4-to-1 Multiplexer Test Results");
		$display("===============================");
		$display("Total tests: %0d", 64);
		$display("Passed:      %0d", 64 - errors);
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
