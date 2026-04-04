library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_sumador_2bits is
-- Testbench no tiene puertos
end tb_sumador_2bits;

architecture Behavioral of tb_sumador_2bits is
    -- Señales internas para conectar al sumador
    signal A, B : STD_LOGIC_VECTOR(1 downto 0);
    signal SUM : STD_LOGIC_VECTOR(1 downto 0);
    signal CARRY_OUT : STD_LOGIC;
begin
    -- Instanciamos el sumador
    UUT: entity work.sumador_2bits
        port map (
            A => A,
            B => B,
            SUM => SUM,
            CARRY_OUT => CARRY_OUT
        );

    -- Proceso para generar estímulos de prueba
    stim_proc: process
    begin
        -- Probamos todas las combinaciones posibles de 2 bits
        for i in 0 to 3 loop
            for j in 0 to 3 loop
                A <= std_logic_vector(to_unsigned(i, 2));
                B <= std_logic_vector(to_unsigned(j, 2));
                wait for 10 ns; -- Espera 10 ns entre pruebas
            end loop;
        end loop;

        wait; -- Fin de la simulación
    end process;

end Behavioral;