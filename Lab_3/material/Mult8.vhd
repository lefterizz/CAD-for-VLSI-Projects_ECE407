library IEEE; 
use IEEE.std_logic_1164.all;

entity Mult8 is 
port (A, B: in std_logic_vector(3 downto 0); Start, CLK, Reset: in std_logic;
Result: out std_logic_vector(7 downto 0); Done: out std_logic); end Mult8;
architecture Structure of Mult8 is 

component Mux8 port (A,B:std_logic_vector(7 downto 0);Sel:std_logic;Y:out std_logic_vector(7 downto 0));end component;
component AllZero port (X : std_logic_vector;F:out std_logic );end component;
component Adder8 port (A,B:std_logic_vector(7 downto 0);Cin:std_logic;Cout:out std_logic;Sum:out std_logic_vector(7 downto 0));end component;
component Register8 port (D:std_logic_vector(7 downto 0);Clk,Clr:std_logic; Q:out std_logic_vector(7 downto 0));end component;
component ShiftN port (CLK,CLR,LD,SH,DIR:std_logic;D:std_logic_vector(7 downto 0);Q:out std_logic_vector(7 downto 0));end component;
component SM_1 port (Start,CLK,LSB,Stop,Reset:std_logic;Init,Shift,Add,Done:out std_logic);end component;

signal SRA1, SRB, ADDout, MUXout, REGout: std_logic_vector(7 downto 0);
signal Zero, Init, Shift, Add, Low: std_logic := '0'; signal High: std_logic := '1';
signal F, OFL, REGclr: std_logic; 
signal A_int, B_int: std_logic_vector(7 downto 0);

begin 

A_int <= "0000" & A;
B_int <= "0000" & B;
REGclr <= Init or Reset; Result  <= REGout;

SR1 : ShiftN port map(CLK=>CLK,CLR=>Reset,LD=>Init,SH=>Shift,DIR=>Low ,D=>A_int,Q=>SRA1);
SR2 : ShiftN port map(CLK=>CLK,CLR=>Reset,LD=>Init,SH=>Shift,DIR=>High,D=>B_int,Q=>SRB);
Z1 : AllZero port map(X=>SRA1,F=>Zero);
A1 : Adder8  port map(A=>SRB,B=>REGout,Cin=>Low,Cout=>OFL,Sum=>ADDout);
M1 : Mux8    port map(A=>ADDout,B=>REGout,Sel=>Add,Y=>MUXout);
R1 : Register8 port map(D=>MUXout,Q=>REGout,Clk=>CLK,Clr=>REGclr);
F1 : SM_1    port map(Start,CLK,SRA1(0),Zero,Reset,Init,Shift,Add,Done);
end;
