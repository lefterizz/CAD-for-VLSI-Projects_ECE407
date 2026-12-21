library ieee;
use ieee.std_logic_1164.all;

entity ex1_test is
end ex1_test;

architecture testbench of ex1_test is

    -- signals connecting the testbench to ex1
    signal A, B : std_logic_vector(1 downto 0);
    signal less, equal, greater : std_logic;

begin

    -- connect the ex1 circuit to the testbench signals
    uut : entity work.ex1
        port map (
            A => A,
            B => B,
            less => less,
            equal => equal,
            greater => greater
        );

    -- test all possible combinations of A and B
    stimulus : process
    begin
        -- A = 00
        A <= "00"; B <= "00"; wait for 10 ns;
        A <= "00"; B <= "01"; wait for 10 ns;
        A <= "00"; B <= "10"; wait for 10 ns;
        A <= "00"; B <= "11"; wait for 10 ns;

        -- A = 01
        A <= "01"; B <= "00"; wait for 10 ns;
        A <= "01"; B <= "01"; wait for 10 ns;
        A <= "01"; B <= "10"; wait for 10 ns;
        A <= "01"; B <= "11"; wait for 10 ns;

        -- A = 10
        A <= "10"; B <= "00"; wait for 10 ns;
        A <= "10"; B <= "01"; wait for 10 ns;
        A <= "10"; B <= "10"; wait for 10 ns;
        A <= "10"; B <= "11"; wait for 10 ns;

        -- A = 11
        A <= "11"; B <= "00"; wait for 10 ns;
        A <= "11"; B <= "01"; wait for 10 ns;
        A <= "11"; B <= "10"; wait for 10 ns;
        A <= "11"; B <= "11"; wait for 10 ns;

        wait;
    end process;

end testbench;
