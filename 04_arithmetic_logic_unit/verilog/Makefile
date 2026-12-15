MODULE = alu
TB = alu_tb
SIM = alu_sim

.PHONY: all compile test clean

all: test

compile:
	iverilog -g2012 -Wall -o $(SIM) -s $(TB) rtl/$(MODULE).v tb/$(TB).v

test: compile
	vvp $(SIM)

clean:
	rm -f $(SIM) *.vcd

