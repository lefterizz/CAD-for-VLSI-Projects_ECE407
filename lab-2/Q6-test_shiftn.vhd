
library ieee; 
use ieee.std_logic_1164.all; 
  
entity testbench is 
end testbench; 
  
architecture behave of testbench is 
 
   -- component initialziation
   component ShiftN
      generic (
         TCQ : TIME := 0.3 ns; -- clear delay timer
         TLQ : TIME := 0.5 ns; -- load delay timer
         TSQ : TIME := 0.7 ns -- shift delay timer
      );
      port (
         CLK, CLR, LD, SH, DIR : in std_logic; -- clock and control inpouts
         D : in std_logic_vector; -- data inpout with variable size
         Q : out std_logic_vector -- register outpout with variable size
      );
   end component;
   
constant DATALENGTH : integer := 8; -- 8 bits test inpout and outpout
constant SIGLEN : TIME := 20 ns; -- clock period is 20 ns
subtype seqRange is integer range 0 to 9; -- range 0 to 9 because 10 test values
type DataVect is array(seqRange) of std_logic_vector(DATALENGTH-1 downto 0); -- array of 10 values with 8 bits each
constant TESTDATA : DataVect := ("11111111", "10101010", "10000001", "10101111", "01100011", "10111011", "11111001", "00000001", "10000000", "01010101"); -- values loaded and shifted by the testbench
  
   -- signals connecting testbench to component
   signal clock     : std_logic;
   signal clear     : std_logic;
   signal load      : std_logic;
   signal shift     : std_logic;
   signal direction : std_logic;
   signal dataIn    : std_logic_vector(DATALENGTH-1 downto 0);
   signal dataOut   : std_logic_vector(DATALENGTH-1 downto 0);
 
-- use the architecture for all itS components
for all : ShiftN use entity work.ShiftN( behave ); 
begin 
   -- connect ports to testbench signals
   DUT : ShiftN 
   port map (
      CLK => clock,
      CLR => clear,
      LD  => load,
      SH  => shift,
      DIR => direction,
      D   => dataIn,
      Q   => dataOut
   ); 
  
        
ClkProc:process begin 
   -- clock is 0 for half period and 1 for half period , then the process starts again
   clock <= '0';
   wait for SIGLEN / 2; -- keep clock 0 for 10 ns
   clock <= '1';
   wait for SIGLEN / 2; -- keep clock 1 for 10 ns
end process ClkProc; 
  
StimProc:process begin 
   -- set initial values
   clear <= '1';
   shift <= '0';
   load <= '0';
   direction <= '0';
   dataIn <= (others => '0');

   wait for 40 ns;
   clear <= '0'; 
   
   DirectionLoop:for index in 0 to 9 -- loop through the 10 values
      loop 
         
         -- load current value for one clock 
         dataIn <= TESTDATA(index); -- select value using current index
         load <= '1';
         shift <= '0';
         wait for SIGLEN;
            
         
         load <= '0';
         shift <= '1';
            
         
         if (index > 3) then
            -- shift left if index is 4 - 9
            direction <= '1';
         else 
            -- else shift right if is 0 - 3
            direction <= '0';
         end if;

         
         wait for DATALENGTH * SIGLEN; -- siglen is one clock so wait 8 clocks
         shift <= '0';
      
      end loop DirectionLoop; 
      
      wait; -- stop after 
end process StimProc;  

end behave;

