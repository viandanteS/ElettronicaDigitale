library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Addizionatore_Pipeline is
generic (n : integer := 8);
Port (A : in STD_LOGIC_VECTOR(n-1 downto 0);
      B : in STD_LOGIC_VECTOR(n-1 downto 0);
      C : in STD_LOGIC_VECTOR(n-1 downto 0);
      clk : in STD_LOGIC;
      S : out STD_LOGIC_VECTOR(n+1 downto 0) );
end Addizionatore_Pipeline;

architecture Behavioral of Addizionatore_Pipeline is

signal Reg_A : STD_LOGIC_VECTOR(n-1 downto 0);
signal Reg_B : STD_LOGIC_VECTOR(n-1 downto 0);
signal Reg_C : STD_LOGIC_VECTOR(n downto 0);
signal Reg_sumAB : STD_LOGIC_VECTOR(n downto 0);
signal Reg_S : STD_LOGIC_VECTOR(n+1 downto 0);

signal sumAB : STD_LOGIC_VECTOR (n downto 0);
signal S_out : STD_LOGIC_VECTOR (n+1 downto 0);
signal riportiAdd : STD_LOGIC_VECTOR (n downto 0);
signal riportiSub : STD_LOGIC_VECTOR (n+1 downto 0);
signal P_Add : STD_LOGIC_VECTOR (n-1 downto 0);
signal P_Sub : STD_LOGIC_VECTOR(n downto 0);

begin

process(clk)
begin
if (falling_edge(clk)) then
   Reg_A <= A;
   Reg_B <= B;
   Reg_C <= not (C(n-1) & C);
   Reg_sumAB <= sumAB;
   Reg_S <= S_out; 
end if;
end process;

riportiAdd(0) <=  '0';
myFOR: for i in 0 to n-1 generate
           P_Add(i) <= Reg_A(i) xor Reg_B(i);
           sumAB(i) <= P_Add(i) xor riportiAdd(i);
           riportiAdd(i+1) <= (P_Add(i) and riportiAdd(i)) or (not P_Add(i) and Reg_A(i));
end generate myFOR;
sumAB(n) <= riportiAdd(n) xor P_Add(n-1);

riportiSub(0) <= '1';
mioFOR: for i in 0 to n generate
        P_Sub(i) <= Reg_sumAB(i) xor Reg_C(i);
        S_out(i) <= P_Sub(i) xor riportiSub(i);
        riportiSub(i+1) <= (P_Sub(i) and riportiSub(i)) or (not P_Sub(i) and Reg_sumAB(i));           
end generate mioFOR;
S_out(n+1) <= riportiSub(n+1) xor P_Sub(n);

S <= Reg_S;


end Behavioral;
