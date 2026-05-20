library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.std_logic_arith.ALL; -- Modulo necessario per la conversione da integer a std_logic_vector



entity Testbench8 is

end Testbench8;

architecture Behavioral of Testbench8 is

component MiniALU8
    Port ( A : in STD_LOGIC_VECTOR (7 downto 0);
           B : in STD_LOGIC_VECTOR (7 downto 0);
           cin : in STD_LOGIC;
           R : out STD_LOGIC_VECTOR (8 downto 0));
end component;

signal A : STD_LOGIC_VECTOR (7 downto 0);
signal B : STD_LOGIC_VECTOR (7 downto 0);
signal cin : STD_LOGIC;
signal R : STD_LOGIC_VECTOR (8 downto 0);

begin
    CUT : MiniALU8 port map (A, B, cin, R);
    
    process begin
        -- t=0
        -- Simulazione esaustiva di tutte le possibili combinazioni degli ingressi
        
        -- Caso 1: Addizione
        cin <= '0';
        for i in -2**7 to (2**7)-1 loop
            A <= conv_std_logic_vector(i, 8);
            for j in -2**7 to (2**7)-1 loop
                B <= conv_std_logic_vector(j, 8);
                wait for 10ns;
            end loop;
        end loop;
        
        wait for 100ns;
        
        -- Caso 2: Sottrazione
        cin <= '1';
        for i in -2**7 to (2**7)-1 loop
            A <= conv_std_logic_vector(i, 8);
            for j in -2**7 to (2**7)-1 loop
                B <= conv_std_logic_vector(j, 8);
                wait for 10ns;
            end loop;
        end loop;
    end process;
end Behavioral;
