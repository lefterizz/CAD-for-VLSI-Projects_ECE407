library ieee; 
use ieee.std_logic_1164.all; 
  
entity ShiftN is      
-- TCQ clear delay, TLQ load delay and TSQ shift delay timers
   generic (TCQ : TIME := 0.3 ns; TLQ : TIME := 0.5 ns; 
      TSQ : TIME := 0.7 ns);      
-- inpout and outpout initialziation
-- D and Q have variable size , set when ShiftN is used
   port(CLK, CLR, LD, SH, DIR: in std_logic;       
      D: in std_logic_VECTOR; Q: out std_logic_VECTOR);  -- Q is only outpout    
   begin assert (D'LENGTH <= Q'LENGTH) -- if D is longer than Q then error
      report "D wider than output Q" severity Failure;      
end ShiftN;      
  
architecture Behave of ShiftN is      
   begin Shift: process (CLR, CLK) -- run when CLR or CLK changes
   -- natural number ranges used as the bit positions of the inpout and outpout
   subtype InB  is NATURAL range D'LENGTH-1 downto 0; -- eg 8 bit D , this becomes 7 downto 0
   subtype OutB is NATURAL range Q'LENGTH-1 downto 0;
   -- store current contents of shift register with the same bit range as Q
   variable St: std_logic_VECTOR(OutB);      
   begin      
      -- clears the register without waiting for a clock edge
      if CLR = '1' then       
         St := (others => '0'); -- := changes the variable immediately and sets every bit to 0
         Q <= St after TCQ; -- <= updates the outpout with the cleared value after the TCQ delay  
      -- rising clock edge  , CLK'EVENT checks that CLK changed and CLK='1' means it changed to 1
      elsif CLK'EVENT and CLK='1' then      
         if LD = '1' then -- load has priority over shift
            St := (others => '0'); -- clear all of St first in case Q is wider than D
            St(InB) := D; -- put D in the bit positions defined by the range InB
            Q <= St after TLQ; -- update Q after delay
         elsif SH = '1' then -- shift only if load is not active
            case DIR is       
            when '0' => St := '0' & St(St'LEFT downto 1); -- shift right by adding 0 on the left and removing the last bit
            when others => St := St(St'LEFT-1 downto 0) & '0'; -- shift left by removing the first bit and adding 0 on the right
            end case;      
            Q <= St after TSQ; -- update Q after the delay
         end if;      
      end if;      
   end process;      
end;
