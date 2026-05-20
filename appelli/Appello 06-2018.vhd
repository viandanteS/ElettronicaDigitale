library IEEE;
use IEEE.STD_LOGIC_1164.ALL;


entity MyApp is
generic(n : integer := 8);
Port (A : in std_logic_vector(n-1 downto 0);
      B : in std_logic_vector(n-1 downto 0);
      C : in std_logic_vector(1 downto 0);
      O : out std_logic_vector(n downto 0) );
end MyApp;

architecture Behavioral of MyApp is
signal OP_1 : std_logic_vector(n-1 downto 0);
signal OP_2 : std_logic_vector(n-1 downto 0);
signal P : std_logic_vector(n-1 downto 0);
signal Carry : std_logic_vector(n downto 0);
begin

P <= OP_1 xor OP_2;
Carry(0) <= '0';

with C select
OP_1 <= A when "00",
        not A when "01",
        B when "10",
        not B when "11",
        (others => 'X') when others;

with C select
OP_2 <= (0 => '1', others => '0') when "00",
        (2 => '1', others => '0') when "01",
        (0 => '1', others => '0') when "10",
        (2 => '1', others => '0') when "11",
        (others => 'X') when others;
        
myFOR : for i in 0 to n-1 generate
            O(i) <= P(i) xor Carry(i);
            --Carry(i+1) <= (P(i) and Carry(i)) or (not P(i) and OP_1(i));
            Carry(i+1) <= (OP_1(i) and OP_2(i)) or (P(i) and Carry(i));
end generate myFOR;
O(n) <= Carry(n) xor P(n-1);

end Behavioral;
