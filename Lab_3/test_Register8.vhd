library ieee;
use ieee.std_logic_1164.all;

entity test_Register8 is
end test_Register8;

architecture testbench of test_Register8 is

    -- signals connecting the testbench to the register
    signal CLK, CLR : std_logic;
    signal D, Q : std_logic_vector(7 downto 0);

    -- signals for checking Q and QB of one flip-flop
    signal BitD, BitQ, BitQB : std_logic;

begin

    -- connect the register to the testbench signals
    uut : entity work.Register8
        port map (
            D => D,
            Clk => CLK,
            Clr => CLR,
            Q => Q
        );

    -- the register does not use QB, so check it with a separate flip-flop
    ff : entity work.DFFClr
        port map (
            CLR => CLR,
            CLK => CLK,
            D => BitD,
            Q => BitQ,
            QB => BitQB
        );

    -- generate a clock with a period of 20 ns
    clock : process
    begin
        CLK <= '0';
        wait for 10 ns;
        CLK <= '1';
        wait for 10 ns;
    end process;

    stimulus : process
    begin
        -- clear the outputs even though the inputs are one
        CLR <= '1';
        D <= "11111111";
        BitD <= '1';
        wait for 15 ns;

        -- release clear and load the inputs on the next rising edge
        CLR <= '0';
        wait for 20 ns;

        -- change the inputs between rising edges to also check holding
        D <= "10101010";
        BitD <= '0';
        wait for 20 ns;

        D <= "01010101";
        BitD <= '1';
        wait for 20 ns;

        -- clear at 75 ns without waiting for a rising edge
        CLR <= '1';
        wait for 10 ns;

        -- release clear and load another value
        CLR <= '0';
        D <= "10000001";
        BitD <= '0';
        wait for 10 ns;

        -- load all zeros and then all ones
        D <= "00000000";
        BitD <= '1';
        wait for 20 ns;

        D <= "11111111";
        BitD <= '0';
        wait for 20 ns;

        wait;
    end process;

end testbench;
