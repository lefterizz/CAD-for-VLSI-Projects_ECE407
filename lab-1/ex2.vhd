library ieee;
use ieee.std_logic_1164.all;

entity ex2 is
    port (
        I : in std_logic_vector(7 downto 0); -- I 8bit inpout
        O : out std_logic_vector(3 downto 0) -- 0 4bit outpout
    );
end ex2;

architecture behavioral of ex2 is
begin
    with I select -- encoder O is binary of j which I(j)=1
        O <= "0000" when "00000001", -- example byte 0 of inpout is 1 so outpout is 0
             "0001" when "00000010", -- byte 1 is 1 so outpout is 1 in binary
             "0010" when "00000100",
             "0011" when "00001000",
             "0100" when "00010000",
             "0101" when "00100000",
             "0110" when "01000000",
             "0111" when "10000000",
             "1111" when others;
end behavioral;
