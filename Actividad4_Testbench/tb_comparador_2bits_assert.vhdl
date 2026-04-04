library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_comparador_2bits is
end tb_comparador_2bits;

architecture Behavioral of tb_comparador_2bits is

    signal A, B : STD_LOGIC_VECTOR(1 downto 0);
    signal MAYOR, IGUAL, MENOR : STD_LOGIC;

begin

    -- Instancia del comparador
    UUT: entity work.comparador_2bits
        port map (
            A => A,
            B => B,
            MAYOR => MAYOR,
            IGUAL => IGUAL,
            MENOR => MENOR
        );

    process
        variable a_int, b_int : integer;
    begin

        -- 🔹 Generación de estímulos
        for i in 0 to 3 loop
            for j in 0 to 3 loop

                A <= std_logic_vector(to_unsigned(i,2));
                B <= std_logic_vector(to_unsigned(j,2));

                a_int := i;
                b_int := j;

                wait for 10 ns; -- 🔹 Control de tiempo

                -- 🔹 Verificación con ASSERT

                if a_int > b_int then
                    assert (MAYOR = '1' and IGUAL = '0' and MENOR = '0')
                    report "Error en A > B"
                    severity error;

                elsif a_int = b_int then
                    assert (MAYOR = '0' and IGUAL = '1' and MENOR = '0')
                    report "Error en A = B"
                    severity error;

                else
                    assert (MAYOR = '0' and IGUAL = '0' and MENOR = '1')
                    report "Error en A < B"
                    severity error;

                end if;

            end loop;
        end loop;

        -- Mensaje final
        assert false report "Simulación completada correctamente" severity note;

        wait;

    end process;

end Behavioral;