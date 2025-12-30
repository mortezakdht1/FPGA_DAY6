library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_day6_guard_walk is
end entity;

architecture sim of tb_day6_guard_walk is
    signal clk           : std_logic := '0';
    signal reset_n       : std_logic := '0';
    signal start         : std_logic := '0';
    signal done          : std_logic;
    signal visited_count : unsigned(15 downto 0);
begin

    clk <= not clk after 5 ns;

    dut: entity work.day6_guard_walk
        generic map (
            ROWS => 3,
            COLS => 5
        )
        port map (
            clk           => clk,
            reset_n       => reset_n,
            start         => start,
            done          => done,
            visited_count => visited_count
        );

    process
    begin
        reset_n <= '0';
        wait for 30 ns;
        reset_n <= '1';
        wait for 30 ns;

        start <= '1';
        wait for 10 ns;
        start <= '0';

        wait until done = '1';
        wait for 20 ns;

        report "Visited distinct cells = " & integer'image(to_integer(visited_count));

        wait;
    end process;

end architecture;
