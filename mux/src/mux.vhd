library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use ieee.math_real.all;

ENTITY mux IS
    port(
    d1  : in STD_LOGIC;
    d2  : in STD_LOGIC;
    d3  : in STD_LOGIC;
    d4  : in STD_LOGIC;
    sel  : in STD_LOGIC_VECTOR(1 DOWNTO 0);
    y   : out STD_LOGIC
    );
END ENTITY mux;

architecture mux1 of mux is
    begin
        process (sel, d1, d2, d3, d4)
            begin
                case sel is
                    when "00" => y <= d1;
                    when "01" => y <= d2;
                    when "10" => y <= d3;
                    when "11" => y <= d4;
                    when others => y <= 'X';
                    
                end case;
        end process;
end architecture mux1;