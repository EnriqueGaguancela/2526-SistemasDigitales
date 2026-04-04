library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_comparador_2bits is
end tb_comparador_2bits;

architecture Behavioral of tb_comparador_2bits is
    -- Señales internas para pruebas
    signal A, B : STD_LOGIC_VECTOR(1 downto 0);
    signal MAYOR, IGUAL, MENOR : STD_LOGIC;
begin

    -- Instanciamos el comparador
    UUT: entity work.comparador_2bits
        port map (
            A => A,
            B => B,
            MAYOR => MAYOR,
            IGUAL => IGUAL,
            MENOR => MENOR
        );

    -- Proceso de prueba automática
    process
    begin
        -- Probamos todos los valores posibles (0 a 3)
        for i in 0 to 3 loop
            for j in 0 to 3 loop
                A <= std_logic_vector(to_unsigned(i,2));
                B <= std_logic_vector(to_unsigned(j,2));
                wait for 10 ns; -- tiempo de simulación
            end loop;
        end loop;

        wait; -- Fin de simulación
    end process;

end Behavioral;