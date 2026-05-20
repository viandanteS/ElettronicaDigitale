library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Scorrimento is
generic (n : integer := 8);
Port (A : in std_logic_vector(n-1 downto 0);
      C : in std_logic;
      clk : in std_logic;
      clr : in std_logic;
      set : in std_logic;
      O : out std_logic_vector(n+1 downto 0) );
end Scorrimento;

architecture Behavioral of Scorrimento is
signal Reg : std_logic_vector(n+1 downto 0);
signal Ris : std_logic_vector(n+1 downto 0);
begin

with C select
Ris <= A(n-1) & A & '0' when '0',
       A & "00" when '1',
       (others => 'X') when others;
     
     
 process(clr, clk)
 begin
 if(clr = '1') then 
    Reg <= (others => '0');
 else
 if(falling_edge(clk)) then
    if(set = '1') then
       Reg <= (others => '1');
    else
       Reg <= Ris;
    end if;
 end if;
 end if;
 end process;
     
 O <= Reg;

end Behavioral;
