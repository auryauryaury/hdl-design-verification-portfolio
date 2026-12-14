library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity mux4to1 is
	port (
		-- Declare four single-bit data inputs
		d0 : in std_logic;
		d1 : in std_logic;
		d2 : in std_logic;
		d3 : in std_logic;
		
		-- Declare two-bit selection inputs
		sel : in std_logic_vector(1 downto 0);
		
		-- Declare single-bit output
		y : out std_logic
		
	);
end entity mux4to1;

architecture rtl of mux4to1 is
begin
	-- Implement Boolean expression
	y <=
		(not sel(1) and not sel(0) and d0) or
		(not sel(1) and sel (0) and d1) or
		(sel(1) and not sel(0) and d2) or
		(sel(1) and sel(0) and d3);
	
end architecture rtl;
