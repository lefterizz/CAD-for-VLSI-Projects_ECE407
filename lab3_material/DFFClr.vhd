library IEEE; 
use IEEE.std_logic_1164.all;

entity DFFClr is 
        port (CLR, CLK, D : in std_logic; Q, QB : out std_logic); 
end;
architecture Behave of DFFClr is

begin
    
    process (CLR, CLK)
    begin
        -- Clear resets the outputs without waiting for a clock edge.
        if CLR = '1' then
            Q <= '0';
            QB <= '1';
        -- Otherwise, store D on the rising edge and provide its complement.
        elsif CLK'event and CLK = '1' then
            Q <= D;
            QB <= not D;
        end if;
    end process;
        
end;
