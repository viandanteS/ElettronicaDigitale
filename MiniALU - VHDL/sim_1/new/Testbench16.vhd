library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.std_logic_arith.ALL; -- Modulo necessario per la conversione da integer a std_logic_vector



entity Testbench16 is

end Testbench16;

architecture Behavioral of Testbench16 is

component MiniALU16
    Port ( A : in STD_LOGIC_VECTOR (15 downto 0);
           B : in STD_LOGIC_VECTOR (15 downto 0);
           cin : in STD_LOGIC;
           R : out STD_LOGIC_VECTOR (16 downto 0));
end component;

signal A : STD_LOGIC_VECTOR (15 downto 0);
signal B : STD_LOGIC_VECTOR (15 downto 0);
signal cin : STD_LOGIC;
signal R : STD_LOGIC_VECTOR (16 downto 0);

begin
    CUT : MiniALU16 port map (A, B, cin, R);
    
    process begin
        -- t=0
        
        -- Prove in modalità addizione
        -- Somma di zeri
        cin <= '0';
        A <= (others => '0');
        B <= (others => '0');
        wait for 20ns;
        
        -- Somma di uni
        A <= (others => '1');
        B <= (others => '1');
        wait for 20ns;
        
        A <= (others => '0');
        wait for 20ns;
        
        A <= (others => '1');
        B <= (others => '0');
        wait for 20ns;
        
        -- Operandi randomizzati
        A <= "0110001011101010";
        B <= "0100011101110101";
        wait for 20ns;
        
        A <= "1100011101010101";
        B <= "0011101001010111";
        wait for 20ns;
        
        
        
        -- Prove in modalità sottrazione
        -- Sottrazione di zeri
        cin <= '1';
        A <= (others => '0');
        B <= (others => '0');
        wait for 20ns;
        
        -- Sottrazione di uni
        A <= (others => '1');
        B <= (others => '1');
        wait for 20ns;
        
        A <= (others => '0');
        wait for 20ns;
        
        A <= (others => '1');
        B <= (others => '0');
        wait for 20ns;
        
        -- Operandi randomizzati
        A <= "0110001011101010";
        B <= "0100011101110101";
        wait for 20ns;
        
        A <= "1100011101010101";
        B <= "0011101001010111";
        wait for 20ns;
    end process;
end Behavioral;
