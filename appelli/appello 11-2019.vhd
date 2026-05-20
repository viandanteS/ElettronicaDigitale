library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Incremento is
generic (n : integer := 4);
Port (A : in STD_LOGIC_VECTOR (n-1 downto 0);
      ctr : in STD_LOGIC;
      S : out STD_LOGIC_VECTOR (n downto 0);
      clk : in STD_LOGIC );
end Incremento;

architecture Behavioral of Incremento is

signal Reg_A : STD_LOGIC_VECTOR (n-1 downto 0);
signal C : STD_LOGIC_VECTOR (n downto 0);
signal P : STD_LOGIC_VECTOR (n-1 downto 0);
signal I_A : STD_LOGIC_VECTOR (n-1 downto 0);

begin

process(clk)
begin
if(falling_edge(clk)) then
Reg_A <= A;
end if;
end process;

with(ctr) select
    I_A <= Reg_A when '0',
           not Reg_A when '1',
           (others => 'X') when others;
 
C(0) <= not ctr;
myFOR : for i in 0 to n-1 generate
           S(i) <= Reg_A(i) xor C(i);
           C(i+1) <= Reg_A(i) and C(i);
end generate myFOR; 
S(n) <= Reg_A(n-1) xor C(n); 
end Behavioral;
