library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_comparador_2bits is
end tb_comparador_2bits;

architecture Behavioral of tb_comparador_2bits is

    -- Señales internas para conectar al comparador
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

    -- Proceso principal de prueba
    process
        -- Variables para calcular resultados esperados
        variable a_int, b_int : integer;
    begin

        -- Generación de estímulos: prueba de todos los valores
        for i in 0 to 3 loop
            for j in 0 to 3 loop
                
                -- Asignamos valores a las entradas
                A <= std_logic_vector(to_unsigned(i,2));
                B <= std_logic_vector(to_unsigned(j,2));

                -- Convertir a entero para comparar
                a_int := i;
                b_int := j;

                wait for 10 ns; -- Control de tiempo

                -- VERIFICACIÓN CON ASSERT
                
                -- Caso A > B
                if a_int > b_int then
                    assert (MAYOR = '1' and IGUAL = '0' and MENOR = '0')
                    report "ERROR: A > B incorrecto"
                    severity error;

                -- Caso A = B
                elsif a_int = b_int then
                    assert (MAYOR = '0' and IGUAL = '1' and MENOR = '0')
                    report "ERROR: A = B incorrecto"
                    severity error;

                -- Caso A < B
                else
                    assert (MAYOR = '0' and IGUAL = '0' and MENOR = '1')
                    report "ERROR: A < B incorrecto"
                    severity error;

                end if;

            end loop;
        end loop;

        -- Mensaje final si todo está correcto
        assert false report "Simulación finalizada correctamente" severity note;

        wait; -- Fin del proceso

    end process;

end Behavioral;