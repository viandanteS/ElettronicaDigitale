--Scrivere un codice che svolga le seguenti funzioni in base al segnale di controllo C:
--Per C=00 A+1, C=01 -A-1, C=10 B+1, C=11 -B-1

--presenti possibili errori

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Selettore is
generic (n : integer := 8);
Port (A : in std_logic_vector(n-1 downto 0);
      B : in std_logic_vector(n-1 downto 0);
      C : in std_logic_vector(1 downto 0);
      S : out std_logic_vector(n downto 0) );
end Selettore;

architecture Behavioral of Selettore is
signal I1 : std_logic_vector(n-1 downto 0);
signal I2 : std_logic_vector(n-1 downto 0);
signal Carry : std_logic_vector(n downto 0);
signal P : std_logic_vector(n-1 downto 0);
begin

I1 <= A when C = "00" else
      not(A) when C = "01" else
      B when C = "10" else
      not (B) when C = "11";
      
I2(0) <= '1' when C = "00" else
         '0' when C = "01" else  
         '1' when C = "10" else
         '0' when C = "11";
         
 Carry(0) <= '0';
 
 myFOR : for i in 1 to n-1 generate
         I1(i) <= '0';
         I2(i) <= '0';
 end generate myFOR;
 
 mioFOR : for i in 0 to n-1 generate
             P(i) <= I1(i) xor I2(i);
             S(i) <= P(i) xor Carry(i);
             Carry(i+1) <= (P(i) and Carry(i)) or (not P(i) and I1(i));
 end generate mioFOR;
 
 S(n) <= Carry(n) xor P(n-1);


end Behavioral;
