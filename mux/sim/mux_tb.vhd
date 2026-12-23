library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use ieee.math_real.all;

entity mux_tb is
end entity mux_tb;


architecture sim of mux_tb is
    signal d1, d2, d3, d4   : STD_LOGIC := '0';
    signal sel              : STD_LOGIC_VECTOR(1 DOWNTO 0) := "00";
    signal y                : STD_LOGIC := '0';     

    begin
        dut : entity work.mux(mux1) port map(d1=>d1, d2=>d2, d3=>d3, d4=>d4, sel=>sel, y=>y);

        --process based on any of the signals changing.
        stim    : process 
            variable data       : std_logic_vector(3 DOWNTO 0);
            variable expected   : std_logic;
            variable errors     : natural := 0;
        begin
            for s in 0 to 3 loop
                for v in 0 to 15 loop
                    data := std_logic_vector(to_unsigned(v, 4));
                    d1 <= data(0);
                    d2 <= data(1);
                    d3 <= data(2);
                    d4 <= data(3);
                    sel <= std_logic_vector(to_unsigned(s, 2));
                    
                    wait for 10 ns;

                    expected := data(s);
                    if y /= expected then
                        report "FAIL: sel = " & to_string(sel) & " data = " & to_string(data) severity error;
                        errors := errors + 1;
                    end if;
                end loop; --dataloop
            end loop; --selloop

            report "Done: 64 cases, " & integer'image(errors) & " errors"; 
            wait;
        end process;
    
end architecture;