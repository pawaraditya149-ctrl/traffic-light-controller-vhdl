library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity traffic_light_controller is
    Port (
        clk   : in  STD_LOGIC;
        reset : in  STD_LOGIC;

        A_R   : out STD_LOGIC;
        A_Y   : out STD_LOGIC;
        A_G   : out STD_LOGIC;

        B_R   : out STD_LOGIC;
        B_Y   : out STD_LOGIC;
        B_G   : out STD_LOGIC
    );
end traffic_light_controller;

architecture Behavioral of traffic_light_controller is

    type state_type is (S0, S1, S2, S3);
    signal state : state_type := S0;

begin

    process(clk, reset)
    begin
        if reset = '1' then
            state <= S0;

        elsif rising_edge(clk) then
            case state is

                when S0 =>
                    state <= S1;

                when S1 =>
                    state <= S2;

                when S2 =>
                    state <= S3;

                when S3 =>
                    state <= S0;

            end case;
        end if;
    end process;

    process(state)
    begin

        -- Default: all lights OFF
        A_R <= '0';
        A_Y <= '0';
        A_G <= '0';

        B_R <= '0';
        B_Y <= '0';
        B_G <= '0';

        case state is

            -- Road A Green, Road B Red
            when S0 =>
                A_G <= '1';
                B_R <= '1';

            -- Road A Yellow, Road B Red
            when S1 =>
                A_Y <= '1';
                B_R <= '1';

            -- Road A Red, Road B Green
            when S2 =>
                A_R <= '1';
                B_G <= '1';

            -- Road A Red, Road B Yellow
            when S3 =>
                A_R <= '1';
                B_Y <= '1';

        end case;

    end process;

end Behavioral;