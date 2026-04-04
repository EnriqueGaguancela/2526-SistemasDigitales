library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Entidad del multiplexor
entity mux2a1 is
    Port (
        A : in STD_LOGIC;  -- Entrada 0
        B : in STD_LOGIC;  -- Entrada 1
        S : in STD_LOGIC;  -- Selector
        Y : out STD_LOGIC  -- Salida
    );
end mux2a1;

-- Arquitectura (flujo de datos)
architecture Dataflow of mux2a1 is
begin
    -- Implementación lógica del multiplexor
    Y <= (A and not S) or (B and S);
end Dataflow;