library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity pc is
    generic (
        WIDTH : positive := 8                                 -- data width in bits (design-time constant, default 8)
    );
    port (
        clk  : in  std_logic;                                 -- PC changes only on the rising edge
        rst  : in  std_logic;                                 -- 1 = back to address 0, beats everything
        inc  : in  std_logic;                                 -- 1 = count up by 1 (next instruction)
        load : in  std_logic;                                 -- 1 = take d (jump), beats inc
        d    : in  std_logic_vector(WIDTH - 1 downto 0);      -- jump address, from the IR
        q    : out std_logic_vector(WIDTH - 1 downto 0)       -- current address, to the MAR
    );
end entity;

architecture rtl of pc is

    -- internal copy of the address: unsigned so it can count, and readable (q is an output)
    signal count : unsigned(WIDTH - 1 downto 0);

begin

    process (clk)
    begin
        if rising_edge(clk) then
            if rst = '1' then
                count <= (others => '0');
            elsif load = '1' then
                count <= unsigned(d);
            elsif inc = '1' then
                count <= count + 1;
            end if;
        end if;
    end process;

    q <= std_logic_vector(count);

end architecture;
