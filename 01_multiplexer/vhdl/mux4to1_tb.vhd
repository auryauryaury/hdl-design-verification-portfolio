library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity mux4to1_tb is
end entity mux4to1_tb;

architecture sim of mux4to1_tb is
	
	-- Internal signal declarations
	signal d0 : std_logic;
	signal d1 : std_logic;
	signal d2 : std_logic;
	signal d3 : std_logic;
	
	signal sel : std_logic_vector(1 downto 0);
	
	signal y : std_logic;
	
begin

	-- DUT instantiation
	dut : entity work.mux4to1(rtl)
		port map (
			d0 => d0,
			d1 => d1,
			d2 => d2,
			d3 => d3,
			sel => sel,
			y => y
		);
		
		stimulus : process
		begin
			
			-- Initialize four data inputs
			d0 <= '1';
			d1 <= '0';
			d2 <= '1';
			d3 <= '0';
			
			-- Select d0, wait, and assert output
			sel <= "00";
			wait for 10 ns;
			assert y = '1'
				report "Test 1 failed"
				severity error;
			
			-- Select d1, wait, and assert output
			sel <= "01";
			wait for 10 ns;
			assert y = '0'
				report "Test 2 failed"
				severity error;
			
			-- Select d2, wait, and assert output
			sel <= "10";
			wait for 10 ns;
			assert y = '1'
				report "Test 3 failed"
				severity error;
			
			-- Select d3, wait, and assert output
			sel <= "11";
			wait for 10 ns;
			assert y = '0'
				report "Test 4 failed"
				severity error;
			
			report "Testing complete" severity note;
			
			sel <= "00";
			wait for 10 ns;
			
			wait;
		end process;
	
end architecture sim;
