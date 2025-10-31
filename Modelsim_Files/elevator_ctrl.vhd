library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

ENTITY  elevator_ctrl IS
  generic (
    NUM_FLOORS : integer := 10;
    NUM_BITS   : integer := 4
  );
  port (
    CLK, RST ,Enable       : in  std_logic; 
    REQUEST         : in  std_logic_vector(NUM_BITS-1 downto 0);
    moving_up_led   : out std_logic;
    moving_down_led : out std_logic;
    door_open_led   : out std_logic;
    cur_floor       : out std_logic_vector(3 downto 0);
    seven_seg_out   : out std_logic_vector(6 downto 0)
  );
end entity elevator_ctrl;

architecture RTL of elevator_ctrl is

  
  signal one_sec_tick      : std_logic;
  signal current_floor_vec : std_logic_vector(NUM_BITS-1 downto 0);
  signal next_floor_vec    : std_logic_vector(NUM_BITS-1 downto 0);

  signal moving_up_sig, moving_down_sig, door_open_sig : std_logic;

  signal rst_internal      : std_logic;
  signal enable_internal   : std_logic;

  signal latched_request   : std_logic_vector(NUM_BITS-1 downto 0);
  signal enable_prev       : std_logic;

begin

 rst_internal    <= not RST;      -- ACTIVE LOW
  enable_internal <= not Enable;   -- ACTIVE LOW 
 
  process(CLK, RST)
  begin
    if rst_internal = '1' then
      latched_request <= (others => '0');
      enable_prev     <= '0';
    elsif rising_edge(CLK) then
      enable_prev <= enable_internal;
      
   
      if enable_internal  = '1' and enable_prev = '0' then
        latched_request <= REQUEST; 
      end if;
    end if;
  end process;


  timer : entity work.timer
    port map (
      clk        => CLK,
      rst        => rst_internal,
      enable_1s  => one_sec_tick
    );

  fsm : entity work.FSM
    generic map (
      NUM_FLOORS => NUM_FLOORS,
      NUM_BITS   => NUM_BITS
    )
    port map (
      CLK                 => CLK,
      RST                 => rst_internal,
      one_sec_tick_in     => one_sec_tick,
      requested_next_floor => next_floor_vec,
      reached_floor       => current_floor_vec,
      moving_up           => moving_up_sig,
      moving_down         => moving_down_sig,
      doOor_open          => door_open_sig
    );

 
  req_solver : entity work.REQ_SOLVER
    generic map (
      NUM_FLOORS => NUM_FLOORS,
      NUM_BITS   => NUM_BITS
    )
    port map (
      RST          => rst_internal,
      CLK          => CLK,
      DIR     => moving_up_sig,
		ENABLE       => Enable,
      REQUEST      => REQUEST,
      CURRENTFLOOR => current_floor_vec,
      NEXTFLOOR    => next_floor_vec
    );


  ssd_inst : entity work.SSD
    port map (
      BCD      => current_floor_vec(3 downto 0),
      segments => seven_seg_out
    );

  cur_floor       <= current_floor_vec;
  moving_up_led   <= moving_up_sig;
  moving_down_led <= moving_down_sig;
  door_open_led   <= door_open_sig;

end architecture RTL;


