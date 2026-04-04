library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Testbench no tiene puertos
entity tb_AND_Gate is
end tb_AND_Gate;

architecture sim of tb_AND_Gate is
    -- Señales internas para conectar con la compuerta AND
    signal A, B, Y : STD_LOGIC;
begin
    -- Instanciación del módulo AND
    uut: entity work.AND_Gate
        port map (
            A => A,
            B => B,
            Y => Y
        );

    -- Proceso para probar todas las combinaciones de entradas
    process
    begin
        -- Combinación 0 0
        A <= '0'; B <= '0'; wait for 10 ns;
        -- Combinación 0 1
        A <= '0'; B <= '1'; wait for 10 ns;
        -- Combinación 1 0
        A <= '1'; B <= '0'; wait for 10 ns;
        -- Combinación 1 1
        A <= '1'; B <= '1'; wait for 10 ns;

        wait; -- Fin de la simulación
    end process;
end sim;