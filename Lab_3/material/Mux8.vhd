library IEEE; 
use IEEE.std_logic_1164.all;

entity Mux8 is 
        port (A, B : in std_logic_vector (7 downto 0); 
        Sel : in std_logic := '0'; Y : out std_logic_vector (7 downto 0));
end;
architecture Behave of Mux8 is
begin 
         Y <= A  when Sel = '1' else B;
end;