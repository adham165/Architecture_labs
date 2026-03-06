library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity REGISTER_FILE_tb is
end REGISTER_FILE_tb;

architecture Behavioral of REGISTER_FILE_tb is

    -- signals to connect to the DUT
    signal clk : STD_LOGIC := '0';
    signal ReadRegister1, ReadRegister2, WriteRegister : STD_LOGIC_VECTOR(4 downto 0);
    signal RegWrite : STD_LOGIC := '0';
    signal WriteData : STD_LOGIC_VECTOR(31 downto 0);
    signal ReadData1, ReadData2 : STD_LOGIC_VECTOR(31 downto 0);

begin
    uut: entity work.REGISTER_FILE
        port map(
            clk => clk,
            ReadRegister1 => ReadRegister1,
            ReadRegister2 => ReadRegister2,
            WriteRegister => WriteRegister,
            RegWrite => RegWrite,
            WriteData => WriteData,
            ReadData1 => ReadData1,
            ReadData2 => ReadData2
        );
    clk_process: process
    begin
        while true loop
            clk <= '1';
            wait for 5 ns;
            clk <= '0';
            wait for 5 ns;
        end loop;
    end process;
    stim_proc: process
    begin
	wait for 7ns;
        WriteRegister <= "00001";
        WriteData <= X"00000000";
        RegWrite <= '1';
        ReadRegister1 <= "00001";  
        ReadRegister2 <= "00000";  
        wait for 10 ns;
        
        WriteRegister <= "00010";
        WriteData <= X"FFFFFFFF";
        RegWrite <= '1';
        ReadRegister1 <= "00001";
        ReadRegister2 <= "00010";
        wait for 10 ns;

	WriteRegister <= "00010";
        WriteData <= X"00000000";
        RegWrite <= '0';
        ReadRegister1 <= "00001";
        ReadRegister2 <= "00010";
        wait for 10 ns;
        
        wait;
    end process;

end Behavioral;