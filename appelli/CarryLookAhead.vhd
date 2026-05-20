--traccia gennaio 2022, carry look ahead con operandi a 4 bit

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity CarryLookAhead is
Port (A : in std_logic_vector (3 downto 0);
      B : in std_logic_vector (3 downto 0);
      S : out std_logic_vector (4 downto 0) );
end CarryLookAhead;

architecture Behavioral of CarryLookAhead is

signal P : std_logic_vector (3 downto 0);
signal G : std_logic_vector (3 downto 0);
signal C : std_logic_vector (4 downto 0);

begin

P <= A xor B;
G <= A and B;
--G <= not P and A == (A xnor B) and A == (A and A) xnor (A and B) == A xnor (A and B) == (A xnor A) and (A xnor B) == '1' and (A xnor B) == A xnor B
C(0) <= '0';

myFOR : for i in 0 to 3 generate
            S(i) <= P(i) xor C(i);  
end generate myFOR;

S(4) <= P(3) xor C(4);

C(1) <= G(0) or (P(0) and C(0));
C(2) <= G(1) or (P(1) and G(0)) or (P(1) and P(0) and C(0));
C(3) <= G(2) or (P(2) and G(1)) or (P(2) and P(1) and G(0)) or  (P(2) and P(1) and P(0) and C(0));
--C(4) <= P(3) and C(3) or G(3);
C(4) <= G(3) or (P(3) and G(2)) or (P(3) and P(2) and G(1)) or (P(3) and P(2) and P(1) and G(0)) or (P(3) and P(2) and P(1) and P(0) and C(0));


end Behavioral;
