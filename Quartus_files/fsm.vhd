library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

ENTITY FSM IS
  GENERIC (
    NUM_FLOORS : INTEGER := 10;
    NUM_BITS   : INTEGER := 4
  );
  PORT(
    	RST, CLK : IN STD_LOGIC;
        one_sec_tick_in : IN STD_LOGIC;
        requested_next_floor : IN STD_LOGIC_VECTOR(NUM_BITS - 1 DOWNTO 0);
        reached_floor : OUT STD_LOGIC_VECTOR(NUM_BITS - 1 DOWNTO 0);
        moving_up : OUT STD_LOGIC;
        moving_down : OUT STD_LOGIC;
        doOor_open : OUT STD_LOGIC
  );
END ENTITY;

ARCHITECTURE FSM_ARCH OF fsm IS

    TYPE fsm_state_type IS (IDLE, UP, DOWN, DOOR_OPEN);
    SIGNAL state_reg, state_next : fsm_state_type := IDLE;
    SIGNAL current_floor, current_floor_next : INTEGER RANGE 0 TO NUM_FLOORS-1 := 0;
    SIGNAL target_floor : INTEGER RANGE 0 TO NUM_FLOORS-1 := 0;
    SIGNAL direction, direction_next : INTEGER RANGE 0 TO 2 := 0;
    SIGNAL sec_counter, sec_counter_next : INTEGER RANGE 0 TO 2 := 0;
    SIGNAL prev_target : INTEGER RANGE 0 TO NUM_FLOORS-1 := 0;

  

BEGIN
    reached_floor <= std_logic_vector(to_unsigned(current_floor, NUM_BITS));

    PROCESS(CLK, RST)
    BEGIN
        IF RST = '1' THEN
            state_reg <= IDLE;
            direction <= 0;
            sec_counter <= 0;
            prev_target <= 0;
        ELSIF rising_edge(CLK) THEN
            state_reg <= state_next;
            current_floor <= current_floor_next;
            direction <= direction_next;
            sec_counter <= sec_counter_next;
            prev_target <= target_floor;
        END IF;
    END PROCESS;

    PROCESS(state_reg, requested_next_floor, current_floor, sec_counter, one_sec_tick_in, direction, prev_target)
        VARIABLE target_temp : INTEGER;
    BEGIN
        moving_up <= '0';
        moving_down <= '0';
        doOor_open <= '0';
        
        state_next <= state_reg;
        current_floor_next <= current_floor;
        direction_next <= direction;
        sec_counter_next <= sec_counter;
        
        target_temp := to_integer(unsigned(requested_next_floor));
        IF target_temp >= NUM_FLOORS THEN
            target_temp := current_floor;
        END IF;
        target_floor <= target_temp;

        CASE state_reg IS
            WHEN IDLE =>
                
                IF direction = 0 THEN
                    IF target_floor > current_floor THEN
                        direction_next <= 1;
                        state_next <= UP;
                    ELSIF target_floor < current_floor THEN
                        direction_next <= 2;
                        state_next <= DOWN;
                    END IF;
                ELSIF direction = 1 THEN                
                    IF target_floor > current_floor THEN
                        state_next <= UP;
                    ELSIF target_floor < current_floor THEN
                        direction_next <= 2;
                        state_next <= DOWN;
                    END IF;
                ELSIF direction = 2 THEN
                    IF target_floor < current_floor THEN
                        state_next <= DOWN;
                    ELSIF target_floor > current_floor THEN
                        direction_next <= 1;
                        state_next <= UP;
                    END IF;
                END IF;

            WHEN UP =>
                moving_up <= '1';
                direction_next <= 1;
                IF current_floor = target_floor THEN
                    state_next <= DOOR_OPEN;
                ELSIF one_sec_tick_in = '1' THEN
                    sec_counter_next <= sec_counter + 1;
                    IF sec_counter >= 1 THEN
                        sec_counter_next <= 0;
                        current_floor_next <= current_floor + 1;
                    END IF;
                END IF;

            WHEN DOWN =>
                moving_down <= '1';
                direction_next <= 2;
                IF current_floor = target_floor THEN
                    state_next <= DOOR_OPEN;
                ELSIF one_sec_tick_in = '1' THEN
                    sec_counter_next <= sec_counter + 1;
                    IF sec_counter >= 1 THEN
                        sec_counter_next <= 0;
                        current_floor_next <= current_floor - 1;
                    END IF;
                END IF;

            WHEN DOOR_OPEN =>
                doOor_open <= '1';
                direction_next <= direction;
                IF one_sec_tick_in = '1' THEN
                    IF sec_counter >= 1 THEN
                        sec_counter_next <= 0;
                        state_next <= IDLE;
                    ELSE
                        sec_counter_next <= sec_counter + 1;
                    END IF;
                END IF;

            WHEN OTHERS =>
                state_next <= IDLE;
        END CASE;
    END PROCESS;
END FSM_ARCH;

