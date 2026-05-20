library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Moltiplicatore is
Port (A : in std_logic_vector (3 downto 0); --signed
      B : in std_logic_vector(1 downto 0); --unsigned
      clk : in std_logic;
      R : out std_logic_vector (5 downto 0) );
end Moltiplicatore;

architecture Behavioral of Moltiplicatore is

signal Reg : std_logic_vector (5 downto 0);
signal Ris : std_logic_vector (5 downto 0);
signal P1 : std_logic_vector (5 downto 0);
signal P2 : std_logic_vector (5 downto 0);
signal C : std_logic_vector(5 downto 0);
signal prop : std_logic_vector(5 downto 0);

begin
myFOR : for i in 0 to 3 generate
           P1(i) <= B(0) and A(i);
           P2(i+1) <= B(1) and A(i);
end generate myFOR;

P2(0) <= '0';
P2(5) <= P2(4);

P1(4) <= P1(3);
P1(5) <= P1(3);

C(0) <= '0';

mioFOR : for i in 0 to 4 generate
            prop(i) <= P1(i) xor P2(i);
            C(i+1) <= C(i) when prop(i) = '1' else
                      P1(i) when prop(i) = '0' else
                      'X';
            Ris(i) <= prop(i) xor C(i);
end generate mioFOR;
Ris(5) <= C(5);

process(clk)
begin
if (rising_edge(clk)) then
   Reg <= Ris;
end if;
end process;

R <= Reg;


end Behavioral;
