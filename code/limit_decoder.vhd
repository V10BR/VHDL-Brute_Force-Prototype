-- limit_decoder vai limitar o numero de tentativas 
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity limit_decoder is
    port(
        LIMIT_SEL   : in  std_logic_vector(2 downto 0);
        LIMIT_VALUE : out std_logic_vector(6 downto 0)
    );
end limit_decoder;

architecture decoder of limit_decoder is

begin

    process(LIMIT_SEL)
    begin

        case LIMIT_SEL is

            when "000" =>
                LIMIT_VALUE <= "0001010"; -- 10

            when "001" =>
                LIMIT_VALUE <= "0010100"; -- 20

            when "010" =>
                LIMIT_VALUE <= "0011110"; -- 30

            when "011" =>
                LIMIT_VALUE <= "0101000"; -- 40

            when "100" =>
                LIMIT_VALUE <= "0110010"; -- 50

            when "101" =>
                LIMIT_VALUE <= "0111100"; -- 60

            when "110" =>
                LIMIT_VALUE <= "1010000"; -- 80

            when "111" =>
                LIMIT_VALUE <= "1100100"; -- 100

            when others =>
                LIMIT_VALUE <= "0001010"; -- MÍNIMO DE 10 TENTATIVAS

        end case;

    end process;

end architecture decoder;