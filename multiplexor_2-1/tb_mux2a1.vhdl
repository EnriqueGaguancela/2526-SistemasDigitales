library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_mux2a1 is
end tb_mux2a1;

architecture Behavioral of tb_mux2a1 is
    signal A, B, S, Y : STD_LOGIC;
begin

    -- Instanciamos el multiplexor
    UUT: entity work.mux2a1
        port map (
            A => A,
            B => B,
            S => S,
            Y => Y
        );

    -- Proceso de prueba
    process
    begin
        -- Caso 1
        A <= '0'; B <= '1'; S <= '0'; wait for 10 ns;
        -- Esperado: Y = A = 0

        -- Caso 2
        A <= '0'; B <= '1'; S <= '1'; wait for 10 ns;
        -- Esperado: Y = B = 1

        -- Caso 3
        A <= '1'; B <= '0'; S <= '0'; wait for 10 ns;
        -- Esperado: Y = A = 1

        -- Caso 4
        A <= '1'; B <= '0'; S <= '1'; wait for 10 ns;
        -- Esperado: Y = B = 0

        wait; -- Fin de simulación
    end process;

end Behavioral;