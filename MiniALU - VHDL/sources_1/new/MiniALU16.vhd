library IEEE;
use IEEE.STD_LOGIC_1164.ALL;



entity MiniALU16 is
    Port ( A : in STD_LOGIC_VECTOR (15 downto 0);
           B : in STD_LOGIC_VECTOR (15 downto 0);
           cin : in STD_LOGIC;
           R : out STD_LOGIC_VECTOR (16 downto 0));
end MiniALU16;

architecture Struct of MiniALU16 is

component MiniALU
    generic (n : integer);
    Port ( A : in STD_LOGIC_VECTOR (n-1 downto 0);
           B : in STD_LOGIC_VECTOR (n-1 downto 0);
           cin : in STD_LOGIC;
           R : out STD_LOGIC_VECTOR (n downto 0));
end component;

begin

MiniALU16 : MiniALU generic map (16) port map (A, B, cin, R);

end Struct;