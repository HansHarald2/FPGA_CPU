library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity pc_tb is
end entity;

architecture sim of pc_tb is

    constant CLK_PERIOD : time := 10 ns;

    signal clk  : std_logic := '0';
    signal rst  : std_logic := '0';
    signal load : std_logic := '0';
    signal inc : std_logic := '0';
    signal d    : std_logic_vector(7 downto 0) := (others => '0');
    signal q    : std_logic_vector(7 downto 0);

begin

    clk <= not clk after CLK_PERIOD / 2;

    dut: entity work.pc
        generic map (
            WIDTH => 8
        )
        port map (
            clk  => clk,
            rst  => rst,
            inc  => inc,
            load => load,
            d    => d,
            q    => q
        );

    stimulus: process
    begin
        -- Test 1: reset (must come first: before it, count is still 'U')
        rst <= '1'; load <= '0'; inc <= '1'; d <= x"00";
        wait until falling_edge(clk);
        assert q = x"00" report "Test 1 failed: reset" severity error;

        -- Test 2: inc 1
        rst <= '0'; load <= '0'; inc <= '1'; d <= x"00";
        wait until falling_edge(clk);
        assert q = x"01" report "Test 2 failed: inc 1" severity error;

        -- Test 3: inc 2
        rst <= '0'; load <= '0'; inc <= '1'; d <= x"00";
        wait until falling_edge(clk);
        assert q = x"02" report "Test 3 failed: inc 2" severity error;

        -- Test 4: inc 3
        rst <= '0'; load <= '0'; inc <= '1'; d <= x"00";
        wait until falling_edge(clk);
        assert q = x"03" report "Test 4 failed: inc 3" severity error;

        -- Test 5: no control, keep
        rst <= '0'; load <= '0'; inc <= '0'; d <= x"00";
        wait until falling_edge(clk);
        assert q = x"03" report "Test 5 failed: keep" severity error;

        -- Test 6: jump
        rst <= '0'; load <= '1'; inc <= '0'; d <= x"10";
        wait until falling_edge(clk);
        assert q = x"10" report "Test 6 failed: jump" severity error;

        -- Test 7: load beats inc
        rst <= '0'; load <= '1'; inc <= '1'; d <= x"20";
        wait until falling_edge(clk);
        assert q = x"20" report "Test 7 failed: load beats inc" severity error;

        -- Test 8: reset beats load
        rst <= '1'; load <= '1'; inc <= '1'; d <= x"30";
        wait until falling_edge(clk);
        assert q = x"00" report "Test 8 failed: reset beats load" severity error;

        -- Test 9: load FF
        rst <= '0'; load <= '1'; inc <= '0'; d <= x"FF";
        wait until falling_edge(clk);
        assert q = x"FF" report "Test 9 failed: load FF" severity error;

        -- Test 10: wrap around FF + 1 = 00
        rst <= '0'; load <= '0'; inc <= '1'; d <= x"00";
        wait until falling_edge(clk);
        assert q = x"00" report "Test 10 failed: wrap around" severity error;

        report "All tests done" severity note;
        std.env.finish;
    end process;

end architecture;
