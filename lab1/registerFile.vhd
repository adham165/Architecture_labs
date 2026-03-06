library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity REGISTER_FILE is
    Port (
	clk : in STD_LOGIC;
        ReadRegister1 : in STD_LOGIC_VECTOR(4 downto 0);
        ReadRegister2 : in STD_LOGIC_VECTOR(4 downto 0);
        WriteRegister : in STD_LOGIC_VECTOR(4 downto 0);
	RegWrite : in STD_LOGIC;
	WriteData : in STD_LOGIC_VECTOR(31 downto 0);
	ReadData1 : out STD_LOGIC_VECTOR(31 downto 0);
	ReadData2 : out STD_LOGIC_VECTOR(31 downto 0)
    );
end REGISTER_FILE;

architecture Behavioral of REGISTER_FILE is
	type registers_array is array (0 to 31) of STD_LOGIC_VECTOR(31 downto 0);
	signal reg : registers_array;
	signal numReadRegister1 : integer range 0 to 31;
	signal numReadRegister2 : integer range 0 to 31;
	signal numWriteRegister : integer range 0 to 31;
	begin
		numReadRegister1 <= to_integer(unsigned(ReadRegister1));
		numReadRegister2 <= to_integer(unsigned(ReadRegister2));
		numWriteRegister <= to_integer(unsigned(WriteRegister));
process(clk)
begin
		if rising_edge(clk) then
    			if RegWrite = '1' then
				reg(numWriteRegister) <= WriteData;
			end if;
		 elsif falling_edge(clk) then
			ReadData1 <= reg(numReadRegister1);
			ReadData2 <= reg(numReadRegister2);
		 end if;
end process;
end Behavioral;
