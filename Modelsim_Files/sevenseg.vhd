
LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.STD_LOGIC_ARITH.ALL;
USE IEEE.STD_LOGIC_UNSIGNED.ALL;

ENTITY SSD IS
    PORT (
        BCD : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
        segments : OUT STD_LOGIC_VECTOR(6 DOWNTO 0)
    );
END SSD;

ARCHITECTURE SSD_arch OF SSD IS
BEGIN
    PROCESS (BCD)
    BEGIN
        CASE BCD IS
            WHEN "0000" => segments <= "1000000";
            WHEN "0001" => segments <= "1111001";
            WHEN "0010" => segments <= "0100100";
            WHEN "0011" => segments <= "0110000";
            WHEN "0100" => segments <= "0011001";
            WHEN "0101" => segments <= "0010010";
            WHEN "0110" => segments <= "0000010";
            WHEN "0111" => segments <= "1111000";
            WHEN "1000" => segments <= "0000000";
            WHEN "1001" => segments <= "0010000";
            WHEN OTHERS => segments <= "1111111";
        END CASE;
    END PROCESS;
END ARCHITECTURE;


