library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;


entity Appello is
generic (n : integer := 8);
Port (A : in std_logic_vector(n-1 downto 0); 
      C : in std_logic;
      clk : in std_logic;
      S : out std_logic_vector(n downto 0) );
end Appello;

architecture Behavioral of Appello is

signal Reg : std_logic_vector(n downto 0);
signal Ris : std_logic_vector(n downto 0);
signal Carry : std_logic_vector(n downto 0);
signal P : std_logic_vector (n-1 downto 0);
signal OP_1 : std_logic_vector(n-1 downto 0);
signal OP_2 : std_logic_vector(n-1 downto 0);

begin

process(clk)
begin
if(falling_edge(clk)) then
   Reg <= Ris;
end if;
end process;

P <= OP_1 xor OP_2;
Carry(0) <= C;

with C select
OP_1 <= A when '0',
        not A when '1',
        (others => 'X') when others;
        
OP_2 <= (0 => '1', others => '0');

myFOR: for i in 0 to n-1 generate
          Ris(i) <= P(i) xor Carry(i);
          Carry(i+1) <= (P(i) and Carry(i)) or (not P(i) and OP_1(i));         
end generate myFOR;
Ris(n) <= Carry(n) xor P(n-1);

S <= Reg;

end Behavioral;
