library IEEE;  
use IEEE.std_logic_1164.all;

entity AllZero is 
        generic(TPD : TIME := 1 ns);
        port (X : std_logic_vector(7 downto 0); F : out std_logic );
end;

architecture Behave of AllZero is
begin 
        process (X) 
        begin 
                F <= '1' after TPD;
                for j in X'RANGE loop
                        if X(j) = '1' then 
                                F <= '0' after TPD;
                        end if;
                end loop;
        end process;
end;