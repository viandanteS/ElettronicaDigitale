library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Sottrattore is
generic (n : integer := 4);
Port (A, B : in STD_LOGIC_VECTOR (n-1 downto 0);
      S : out STD_LOGIC_VECTOR (n downto 0); 
      Clock, Clear : in STD_LOGIC);
end Sottrattore;

architecture Behavioral of Sottrattore is
signal Reg_A : STD_LOGIC_VECTOR (n-1 downto 0);
signal Reg_B : STD_LOGIC_VECTOR (n-1 downto 0);
signal Reg_S : STD_LOGIC_VECTOR (n downto 0);
signal C : STD_LOGIC_VECTOR (n downto 0);
signal aux : STD_LOGIC_VECTOR (n downto 0);
signal P : STD_LOGIC_VECTOR (n-1 downto 0);
--signal I_B : STD_LOGIC_VECTOR (n-1 downto 0);

begin
C(0) <= '1';
process(Clock, Clear)
begin
if (Clear = '1') then
   Reg_A <= (others => '0');
   Reg_B <= (others => '0');
   Reg_S <= (others => '0');
end if;
if rising_edge(Clock) then
   Reg_A <= A;
   Reg_B <= not B;
   Reg_S <= aux;
end if;
end process;
myFOR : for i in 0 to n-1 generate
              P(i) <= Reg_A(i) xor Reg_B(i);
              aux(i) <= P(i) xor C(i);
              C(i+1) <= (P(i) and C(i)) or (not P(i) and Reg_B(i));
   end generate myFOR;
   aux(n) <= Reg_A(n-1) xor Reg_B(n-1) xor C(n); 
S <= Reg_S;
end Behavioral;
