library ieee;
use ieee.std_logic_1164.all;

entity ex2_test is
end ex2_test;

architecture testbench of ex2_test is

    -- signals connecting the testbench to ex2
    signal I : std_logic_vector(7 downto 0);
    signal O : std_logic_vector(3 downto 0);

begin

    -- connect the ex2 circuit to the testbench signals
    uut : entity work.ex2
        port map (
            I => I,
            O => O
        );

    -- test all valid inputs
    stimulus : process
    begin
        I <= "00000001"; wait for 10 ns;
        I <= "00000010"; wait for 10 ns;
        I <= "00000100"; wait for 10 ns;
        I <= "00001000"; wait for 10 ns;
        I <= "00010000"; wait for 10 ns;
        I <= "00100000"; wait for 10 ns;
        I <= "01000000"; wait for 10 ns;
        I <= "10000000"; wait for 10 ns;

        -- test invalid inputs
        I <= "00000000"; wait for 10 ns;
        I <= "00000011"; wait for 10 ns;
        I <= "00100100"; wait for 10 ns;
        I <= "11111111"; wait for 10 ns;

        wait;
    end process;

end testbench;
