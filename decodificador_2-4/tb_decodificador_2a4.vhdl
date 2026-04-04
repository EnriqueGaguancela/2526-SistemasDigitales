library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_decodificador_2a4 is
end tb_decodificador_2a4;

architecture Behavioral of tb_decodificador_2a4 is
    signal A : STD_LOGIC_VECTOR(1 downto 0);
    signal Y : STD_LOGIC_VECTOR(3 downto 0);
begin

    UUT: entity work.decodificador_2a4
        port map (A => A, Y => Y);

    process
    begin
        for i in 0 to 3 loop
            A <= std_logic_vector(to_unsigned(i,2));
            wait for 10 ns;
        end loop;
        wait;
    end process;

end Behavioral;