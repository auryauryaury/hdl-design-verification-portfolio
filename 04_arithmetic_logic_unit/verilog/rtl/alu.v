`timescale 1ns/1ps
`default_nettype none

module alu (
	
	// input eight-bit operands
	input wire [7:0] a,
	input wire [7:0] b,
	
	// input four-bit opcode
	input wire [3:0] opcode,
	
	// output eight-bit result
	output reg [7:0] result,
	
	// output status flags
	output wire zero,
	output wire negative,
	output reg carry
);

	reg [8:0] temp; // temporary result with carry bit


	always @(*) begin
		carry = 1'b0;
		temp = 9'b0;

		case (opcode)
		
			// ADD
			4'h0: begin
				temp = {1'b0, a} + {1'b0, b};
				result = temp[7:0];
				carry = temp[8];
			end
			
			// SUB
			4'h1: begin
				temp = {1'b0, a} - {1'b0, b};
				result = temp[7:0];
				carry = ~temp[8];
			end
			
			// AND
			4'h2: result = a & b;
			
			// OR
			4'h3: result = a | b;
			
			// XOR
			4'h4: result = a ^ b;
			
			// NOT
			4'h5: result = ~a;
			
			// LSL
			4'h6: begin
				carry = a[7];
				result = a << 1;
			end
			
			// LSR
			4'h7: begin
				carry = a[0];
				result = a >> 1;
			end
			
			// default result
			default: result = 8'b00000000;
			
		endcase
	end
	
	assign zero = (result == 8'h00);
	assign negative = result[7];
	
endmodule

`default_nettype wire
