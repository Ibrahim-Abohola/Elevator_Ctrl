LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;

ENTITY REQ_SOLVER IS 
    GENERIC(
        NUM_FLOORS : INTEGER := 10; 
        NUM_BITS : INTEGER := 4 
    );
    PORT(
        RST, CLK : IN STD_LOGIC;
        DIR : IN STD_LOGIC; --0 FOR DOWN // 1 FOR UP
        REQUEST : IN STD_LOGIC_VECTOR(NUM_BITS-1 DOWNTO 0);
        ENABLE : IN STD_LOGIC;
        CURRENTFLOOR : IN STD_LOGIC_VECTOR(NUM_BITS-1 DOWNTO 0);
        NEXTFLOOR : OUT STD_LOGIC_VECTOR(NUM_BITS-1 DOWNTO 0)
    );
END ENTITY;

ARCHITECTURE REQ_SOLVER_ARCH OF REQ_SOLVER IS
    SIGNAL floors_bit_set : STD_LOGIC_VECTOR(NUM_FLOORS - 1 DOWNTO 0) := (OTHERS => '0');
    SIGNAL next_floor_reg : STD_LOGIC_VECTOR(NUM_BITS - 1 DOWNTO 0) := (OTHERS => '0');
    SIGNAL last_requested_floor : STD_LOGIC_VECTOR(NUM_BITS - 1 DOWNTO 0) := (OTHERS => '0');
    SIGNAL internal_direction : STD_LOGIC := '1';
    SIGNAL has_pending_requests : STD_LOGIC := '0';
BEGIN
    NEXTFLOOR <= next_floor_reg;
    
    PROCESS(CLK, RST)
        VARIABLE curr_floor_int : INTEGER;
        VARIABLE req_floor_int : INTEGER;
        VARIABLE next_floor_int : INTEGER;
        VARIABLE found : BOOLEAN;
        VARIABLE found_in_current_dir : BOOLEAN;
        VARIABLE any_request : BOOLEAN;
    BEGIN
        IF RST = '1' THEN
            next_floor_reg <= (OTHERS => '0');
            last_requested_floor <= (OTHERS => '0');
            floors_bit_set <= (OTHERS => '0');
            internal_direction <= '1';
            has_pending_requests <= '0';
        ELSIF rising_edge(CLK) THEN
            curr_floor_int := to_integer(unsigned(CURRENTFLOOR));
            req_floor_int := to_integer(unsigned(REQUEST));
            
           
            IF req_floor_int < NUM_FLOORS AND REQUEST /= last_requested_floor AND ENABLE = '0' THEN
                floors_bit_set(req_floor_int) <= '1';
                last_requested_floor <= REQUEST;
            END IF;
            
            
            IF floors_bit_set(curr_floor_int) = '1' THEN
                floors_bit_set(curr_floor_int) <= '0';
            END IF;
            
            
            any_request := FALSE;
            FOR i IN 0 TO NUM_FLOORS - 1 LOOP
                IF floors_bit_set(i) = '1' THEN
                    any_request := TRUE;
                    EXIT;
                END IF;
            END LOOP;
            
            IF any_request THEN
                has_pending_requests <= '1';
            ELSE
                has_pending_requests <= '0';
            END IF;
            
            found := FALSE;
            found_in_current_dir := FALSE;
            next_floor_int := curr_floor_int;
            
            IF has_pending_requests = '0' AND any_request THEN
        
                internal_direction <= DIR;
            END IF;
            
            IF internal_direction = '1' THEN -- Moving UP
               
                FOR i IN 0 TO NUM_FLOORS - 1 LOOP
                    IF floors_bit_set(i) = '1' AND i > curr_floor_int THEN
                        found_in_current_dir := TRUE;
                        EXIT;
                    END IF;
                END LOOP;
                
               
                IF found_in_current_dir THEN
                    FOR i IN 0 TO NUM_FLOORS - 1 LOOP
                        IF floors_bit_set(i) = '1' AND NOT found AND i > curr_floor_int THEN
                            next_floor_int := i;
                            found := TRUE;
                        END IF;
                    END LOOP;
                ELSE
               
                    internal_direction <= '0';
                    FOR i IN NUM_FLOORS - 1 DOWNTO 0 LOOP
                        IF floors_bit_set(i) = '1' AND NOT found AND i < curr_floor_int THEN
                            next_floor_int := i;
                            found := TRUE;
                        END IF;
                    END LOOP;
                END IF;
                
            ELSE -- Moving DOWN (DIR = '0')
                FOR i IN NUM_FLOORS - 1 DOWNTO 0 LOOP
                    IF floors_bit_set(i) = '1' AND i < curr_floor_int THEN
                        found_in_current_dir := TRUE;
                        EXIT;
                    END IF;
                END LOOP;
                
                IF found_in_current_dir THEN
                    FOR i IN NUM_FLOORS - 1 DOWNTO 0 LOOP
                        IF floors_bit_set(i) = '1' AND NOT found AND i < curr_floor_int THEN
                            next_floor_int := i;
                            found := TRUE;
                        END IF;
                    END LOOP;
                ELSE
                    internal_direction <= '1';
                    FOR i IN 0 TO NUM_FLOORS - 1 LOOP
                        IF floors_bit_set(i) = '1' AND NOT found AND i > curr_floor_int THEN
                            next_floor_int := i;
                            found := TRUE;
                        END IF;
                    END LOOP;
                END IF;
            END IF;
            
            next_floor_reg <= std_logic_vector(to_unsigned(next_floor_int, NUM_BITS));
        END IF;
    END PROCESS;
END REQ_SOLVER_ARCH;

