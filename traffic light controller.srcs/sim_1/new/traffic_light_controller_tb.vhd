library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity traffic_light_controller_tb is
end traffic_light_controller_tb;

architecture Behavioral of traffic_light_controller_tb is

    signal clk   : STD_LOGIC := '0';
    signal reset : STD_LOGIC := '1';

    signal A_R : STD_LOGIC;
    signal A_Y : STD_LOGIC;
    signal A_G : STD_LOGIC;

    signal B_R : STD_LOGIC;
    signal B_Y : STD_LOGIC;
    signal B_G : STD_LOGIC;

begin

    -- Clock generation
    clk <= not clk after 10 ns;

    -- Controller
    uut: entity work.traffic_light_controller
        port map (
            clk   => clk,
            reset => reset,

            A_R => A_R,
            A_Y => A_Y,
            A_G => A_G,

            B_R => B_R,
            B_Y => B_Y,
            B_G => B_G
        );

    -- Test sequence
    process
    begin

        -- Reset
        reset <= '1';
        wait for 50 ns;

        -- Release reset
        reset <= '0';

        -- Run controller
        wait for 2000 ns;

        -- Stop simulation
        wait;

    end process;

end Behavioral;