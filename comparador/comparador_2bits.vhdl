library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL; -- Comporación como números

-- ENTIDAD: define entradas y salidas
entity comparador_2bits is
    Port (
        A : in STD_LOGIC_VECTOR(1 downto 0); -- Entrada A (2 bits)
        B : in STD_LOGIC_VECTOR(1 downto 0); -- Entrada B (2 bits)
        MAYOR : out STD_LOGIC; -- A > B
        IGUAL : out STD_LOGIC; -- A = B
        MENOR : out STD_LOGIC  -- A < B
    );
end comparador_2bits;

-- ARQUITECTURA 1: FLUJO DE DATOS (Dataflow)
architecture Dataflow of comparador_2bits is
begin
    -- Compara A y B como números sin signo (unsigned)
    
    -- Si A es mayor que B → MAYOR = 1
    MAYOR <= '1' when unsigned(A) > unsigned(B) else '0';
    
    -- Si A es igual a B → IGUAL = 1
    IGUAL <= '1' when A = B else '0';
    
    -- Si A es menor que B → MENOR = 1
    MENOR <= '1' when unsigned(A) < unsigned(B) else '0';

end Dataflow;

-- ARQUITECTURA 2: CONDUCTUAL (Behavioral)
architecture Behavioral of comparador_2bits is
begin
    -- Proceso que se ejecuta cada vez que cambian A o B
    process(A, B)
    begin
        -- Comparamos usando estructuras condicionales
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