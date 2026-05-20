library IEEE;
use IEEE.STD_LOGIC_1164.ALL;



entity MiniALU is
    generic (n : integer := 8);
    Port ( A : in STD_LOGIC_VECTOR (n-1 downto 0);
           B : in STD_LOGIC_VECTOR (n-1 downto 0);
           cin : in STD_LOGIC;
           R : out STD_LOGIC_VECTOR (n downto 0));
end MiniALU;

architecture Behavioral of MiniALU is

-- Segnali con gli operandi A e B estesi
signal EA, EB : STD_LOGIC_VECTOR (n downto 0);
signal C : STD_LOGIC_VECTOR (n+1 downto 0);
signal P, G : STD_LOGIC_VECTOR(n downto 0);

begin

    P <= EA xor EB;
    G <= EA and EB;
    
    -- In base al valore di cin, ovvero all'operazione che vogliamo effettuare, il fatto di fornire
    -- un riporto unitario in ingresso al Ripple-Carry va ad aggiungere +1 alla somma tra A e
    -- B negato.
    C(0) <= cin;
    
    EA <= A(n-1) & A;
    -- Selezioniamo come estendere l'operando B a seconda dell'operazione che stiamo svolgendo
    -- Nel caso di somma, avremo A+B, mentre nel caso della sottrazione avremo A + not(B) + 1, che
    -- equivale ad A-B
    with cin select
        EB <= B(n-1) & B when '0',
              (not(B(n-1))) & (not(B)) when others;
    
    C(n+1 downto 1) <= G or (P and C(n downto 0));
    R <= P xor C(n downto 0);
    
end Behavioral;
