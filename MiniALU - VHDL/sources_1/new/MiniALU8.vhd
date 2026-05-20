library IEEE;
use IEEE.STD_LOGIC_1164.ALL;



entity MiniALU8 is
    Port ( A : in STD_LOGIC_VECTOR (7 downto 0);
           B : in STD_LOGIC_VECTOR (7 downto 0);
           cin : in STD_LOGIC;
           R : out STD_LOGIC_VECTOR (8 downto 0));
end MiniALU8;

architecture Struct of MiniALU8 is

component MiniALU
    generic (n : integer);
    Port ( A : in STD_LOGIC_VECTOR (n-1 downto 0);
           B : in STD_LOGIC_VECTOR (n-1 downto 0);
           cin : in STD_LOGIC;
           R : out STD_LOGIC_VECTOR (n downto 0));
end component;

begin

MiniALU8 : MiniALU generic map (8) port map (A, B, cin, R);

end Struct;
