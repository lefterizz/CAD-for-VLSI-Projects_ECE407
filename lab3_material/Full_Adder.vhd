library IEEE; 
use IEEE.std_logic_1164.all;

entity Full_Adder is
	generic (TS: TIME := 20 ns; TC: TIME := 20 ns );
	port( X, Y, Cin: in std_logic; Cout, Sum: out std_logic );
end Full_Adder;

architecture Behave of Full_Adder is
begin
	Sum  <= X xor Y xor Cin after TS;
	Cout <= (X and Y) or (X and Cin) or (Y and Cin) after TC;
end;
