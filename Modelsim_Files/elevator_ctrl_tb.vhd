library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity elevator_ctrl_tb is
end entity;

architecture elevator_ctrl_tb_arch of elevator_ctrl_tb is

  constant CLK_PERIOD : time := 10 ns;

  signal CLK, RST, Enable : std_logic := '0';
  signal REQUEST : std_logic_vector(3 downto 0) := (others => '0');
  signal moving_up_led, moving_down_led, door_open_led : std_logic;
  signal cur_floor : std_logic_vector(3 downto 0);
  signal seven_seg_out : std_logic_vector(6 downto 0);

begin

  uut: entity work.elevator_ctrl
    generic map (
      NUM_FLOORS => 10,
      NUM_BITS   => 4
    )
    port map (
      CLK             => CLK,
      RST             => RST,
      Enable          => Enable,
      REQUEST         => REQUEST,
      moving_up_led   => moving_up_led,
      moving_down_led => moving_down_led,
      door_open_led   => door_open_led,
      cur_floor       => cur_floor, 	
      seven_seg_out   => seven_seg_out
    );

  clk_process : process
  begin
    CLK <= '0';
    wait for CLK_PERIOD / 2;
    CLK <= '1';
    wait for CLK_PERIOD / 2;
  end process;

  stim_proc : process
  begin
    RST <= '0';
    wait for 50 ns;
    RST <= '1';
    wait for 50 ns;

    -- Floor 3
    REQUEST <= "0011";
    Enable <= '1';
    wait for 20 ns;
    Enable <= '0';
    wait for 400 ns;

    -- Floor 7
    REQUEST <= "0111";
    Enable <= '1';
    wait for 20 ns;
    Enable <= '0';
    wait for 400 ns;

    -- Floor 1
    REQUEST <= "0001";
    Enable <= '1';
    wait for 20 ns;
    Enable <= '0';
    wait for 400 ns;

    -- Floor 9
    REQUEST <= "1001";
    Enable <= '1';
    wait for 20 ns;
    Enable <= '0';
    wait for 400 ns;

    -- Floor 5
    REQUEST <= "0101";
    Enable <= '1';
    wait for 20 ns;
    Enable <= '0';
    wait for 400 ns;

    -- Floor 0
    REQUEST <= "0000";
    Enable <= '1';
    wait for 20 ns;
    Enable <= '0';
    wait for 400 ns;

    -- Floor 8
    REQUEST <= "1000";
    Enable <= '1';
    wait for 20 ns;
    Enable <= '0';
    wait for 400 ns;

    -- Floor 4
    REQUEST <= "0100";
    Enable <= '1';
    wait for 20 ns;
    Enable <= '0';
    wait for 400 ns;

    -- Floor 2
    REQUEST <= "0010";
    Enable <= '1';
    wait for 20 ns;
    Enable <= '0';
    wait for 400 ns;

    -- Floor 6
    REQUEST <= "0110";
    Enable <= '1';
    wait for 20 ns;
    Enable <= '0';
    wait for 400 ns;

    -- Floor 10 (failed request)
    REQUEST <= "1010";
    Enable <= '1';
    wait for 20 ns;
    Enable <= '0';
    wait for 400 ns;

    wait for 5 ms;
    wait;
  end process;

end architecture;
