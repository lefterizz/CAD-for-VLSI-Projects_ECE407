library ieee;
use ieee.std_logic_1164.all;

entity ex1 is
    port (
        A, B : in std_logic_vector(1 downto 0); -- define A and B as 2 bit inputs
        less, equal, greater : out std_logic -- define outputs
    );
end ex1;

architecture behavioral of ex1 is
begin
    less <= '1' when A < B else '0'; -- set less to 1 when A is less than B , else its 0
    equal <= '1' when A = B else '0'; -- set equal to 1 when A is equal to B , else its 0
    greater <= '1' when A > B else '0'; -- set greater equal to 1 when A is greater than B , els its 0
end behavioral;
