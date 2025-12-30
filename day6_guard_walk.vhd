library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity day6_guard_walk is
    generic (
        ROWS : integer := 3;
        COLS : integer := 5
    );
    port (
        clk           : in  std_logic;
        reset_n       : in  std_logic;
        start         : in  std_logic;
        done          : out std_logic;
        visited_count : out unsigned(15 downto 0)
    );
end entity;

architecture rtl of day6_guard_walk is

    constant N : integer := ROWS*COLS;

    type grid_t is array(0 to ROWS-1, 0 to COLS-1) of character;

    constant GRID : grid_t := (
        0 => ('.','.','.','.','.'),
        1 => ('.','.','^','#','.'),
        2 => ('.','.','.','.','.')
    );

    type dir_t is (UP, RIGHT, DOWN, LEFT);

    function turn_right(d : dir_t) return dir_t is
    begin
        case d is
            when UP    => return RIGHT;
            when RIGHT => return DOWN;
            when DOWN  => return LEFT;
            when LEFT  => return UP;
        end case;
    end function;

    function idx(r, c : integer) return integer is
    begin
        return r*COLS + c;
    end function;

    signal r, c    : integer range -1 to ROWS := 0;
    signal dir     : dir_t := UP;
    signal running : std_logic := '0';

    signal visited : std_logic_vector(N-1 downto 0) := (others => '0');
    signal cnt     : unsigned(15 downto 0) := (others => '0');

begin

    process(clk, reset_n)
        variable nr, nc : integer;
        variable bitpos : integer;
        variable ahead  : character;
    begin
        if reset_n = '0' then
            r       <= 0;
            c       <= 0;
            dir     <= UP;
            running <= '0';
            done    <= '0';
            visited <= (others => '0');
            cnt     <= (others => '0');

        elsif rising_edge(clk) then
            if start = '1' and running = '0' then
                r       <= 1;
                c       <= 2;
                dir     <= UP;
                running <= '1';
                done    <= '0';
                visited <= (others => '0');
                cnt     <= (others => '0');

            elsif running = '1' then
                bitpos := idx(r, c);
                if visited(bitpos) = '0' then
                    visited(bitpos) <= '1';
                    cnt <= cnt + 1;
                end if;

                nr := r;
                nc := c;

                case dir is
                    when UP    => nr := r - 1; nc := c;
                    when RIGHT => nr := r;     nc := c + 1;
                    when DOWN  => nr := r + 1; nc := c;
                    when LEFT  => nr := r;     nc := c - 1;
                end case;

                if (nr < 0) or (nr >= ROWS) or (nc < 0) or (nc >= COLS) then
                    running <= '0';
                    done    <= '1';
                else
                    ahead := GRID(nr, nc);
                    if ahead = '#' then
                        dir <= turn_right(dir);
                    else
                        r <= nr;
                        c <= nc;
                    end if;
                end if;
            end if;
        end if;
    end process;

    visited_count <= cnt;

end architecture;
