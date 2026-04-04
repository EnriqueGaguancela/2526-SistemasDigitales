library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Entidad: define las entradas y salidas del sumador
entity sumador_2bits is
    Port (
        A         : in  STD_LOGIC_VECTOR(1 downto 0); -- Entrada A de 2 bits
        B         : in  STD_LOGIC_VECTOR(1 downto 0); -- Entrada B de 2 bits
        SUM       : out STD_LOGIC_VECTOR(1 downto 0); -- Salida de la suma
        CARRY_OUT : out STD_LOGIC                     -- Salida del carry final
    );
end sumador_2bits;

architecture Behavioral of sumador_2bits is
    -- Señales internas para guardar los carry entre bits
    signal C0, C1 : STD_LOGIC;
begin

    -- Suma del bit menos significativo
    SUM(0) <= A(0) xor B(0);   -- XOR para la suma del bit 0
    C0     <= A(0) and B(0);   -- AND para el carry del bit 0

    -- Suma del bit más significativo considerando el carry anterior
    SUM(1) <= A(1) xor B(1) xor C0; -- XOR con carry
    C1     <= (A(1) and B(1)) or (A(1) and C0) or (B(1) and C0); -- Carry final

    -- Asignamos el carry final a la salida
    CARRY_OUT <= C1;

end Behavioral;