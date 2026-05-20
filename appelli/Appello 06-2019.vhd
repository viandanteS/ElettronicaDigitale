library IEEE;
use IEEE.STD_LOGIC_1164.ALL;


entity Selezione is
generic (n : integer := 8);
Port (A : in std_logic_vector(n-1 downto 0);
      B : in std_logic_vector(n-1 downto 0);
      Ctrl : in std_logic_vector(1 downto 0);
      clock : in std_logic;
      clear : in std_logic;
      S : out std_logic_vector (n downto 0) );
end Selezione;

architecture Behavioral of Selezione is

signal Reg : std_logic_vector (n downto 0);
signal Ris : std_logic_vector (n downto 0);
signal OP_1 : std_logic_vector (n-1 downto 0);
--signal OP_2 : std_logic_vector (n-1 downto 0);
signal Carry : std_logic_vector (n downto 0);
--signal P : std_logic_vector (n-1 downto 0);

begin

process(clear, clock)
begin
if (clear = '1') then
myFOR : for i in 0 to n loop
           Reg(i) <= '0';
end loop myFOR; 
else
if (falling_edge(clock)) then
    Reg <= Ris;
    end if;
end if;
end process;

with Ctrl select
OP_1 <= A when "00",
        not A when "01",
        B when "10",
        not B when "11",
        (others => 'X') when others;
        
with Ctrl select
Carry(0) <= '0' when "00",
            '1' when "01",
            '0' when "10",
            '1' when "11",
            'X' when others;
        
--P <= OP_1;

mioFOR: for i in 0 to n-1 generate
        Ris(i) <= OP_1(i) xor Carry(i);
        Carry(i+1) <= OP_1(i) and Carry(i);
end generate mioFOR;
Ris(n) <= Carry(n) xor OP_1(n-1);

S <= Reg;


end Behavioral;
