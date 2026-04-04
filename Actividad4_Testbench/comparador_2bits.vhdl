library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity comparador_2bits is
    Port (
        A : in STD_LOGIC_VECTOR(1 downto 0);
        B : in STD_LOGIC_VECTOR(1 downto 0);
        MAYOR : out STD_LOGIC;
        IGUAL : out STD_LOGIC;
        MENOR : out STD_LOGIC
    );
end comparador_2bits;

architecture Behavioral of comparador_2bits is
begin
    process(A, B)
    begin
        if unsigned(A) > unsigned(B) then
            MAYOR <= '1';
            IGUAL <= '0';
            MENOR <= '0';

        elsif A = B then
            MAYOR <= '0';
            IGUAL <= '1';
            MENOR <= '0';

        else
            MAYOR <= '0';
            IGUAL <= '0';
            MENOR <= '1';
        end if;
    end process;
end Behavioral;