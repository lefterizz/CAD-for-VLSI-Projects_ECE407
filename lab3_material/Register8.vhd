library IEEE; 
use IEEE.std_logic_1164.all;

entity Register8 is 
        port (D : in std_logic_vector(7 downto 0); 
        Clk, Clr: in std_logic ; Q : out std_logic_vector(7 downto 0));
end;
architecture Structure of Register8 is
        component DFFClr 
                port (Clr, Clk, D : in std_logic; Q, QB : out std_logic); 
        end component;
        begin 
                STAGES: for i in 7 downto 0 generate
                -- Each flip-flop stores one bit using the shared clock and clear.
                FF: DFFClr port map (Clr => Clr, Clk => Clk, D => D(i),
                                     Q => Q(i), QB => open);

                end generate;
end;
