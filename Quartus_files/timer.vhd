library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity timer is
  port(
    clk        : in  std_logic;    
    rst        : in  std_logic;
    enable_1s  : out std_logic    
  );
end entity;

architecture Behavioral of timer is
  constant CLK_FREQ : integer := 50_000_000; -- 50 MHz
  signal count : integer range 0 to CLK_FREQ-1 := 0;
  signal en_1s : std_logic := '0';
begin

  process(clk, rst)
  begin
    if rst = '1' then
      count <= 0;
      en_1s <= '0';
    elsif rising_edge(clk) then
      en_1s <= '0';  
      if count = CLK_FREQ - 1 then
        count <= 0;
        en_1s <= '1';  
      else
        count <= count + 1;
      end if;
    end if;
  end process;

  enable_1s <= en_1s;

end architecture;

