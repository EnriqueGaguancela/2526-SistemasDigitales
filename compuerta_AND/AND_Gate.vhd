-- Librerías necesarias
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Definición de la entity (interfaz)
entity AND_Gate is
    Port (
        A : in STD_LOGIC;   -- Entrada A
        B : in STD_LOGIC;   -- Entrada B
        Y : out STD_LOGIC   -- Salida Y
    );
end AND_Gate;

-- Definición de la arquitectura (comportamiento)
architecture Behavioral of AND_Gate is
begin
    Y <= A AND B;  -- Operación AND
end Behavioral;