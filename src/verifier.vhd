library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity verifier is
    port(
        CURRENT   : in  std_logic_vector(15 downto 0);   -- combinação da tentativa atual
        REFERENCE : in  std_logic_vector(15 downto 0);   -- combinação da senha
        ENABLE    : in  std_logic;                       -- só compara se o endereço é válido
        MATCH     : out std_logic                        -- 1 = são iguais
    );
end verifier;

architecture rtl of verifier is
begin
    MATCH <= '1' when (ENABLE = '1' and CURRENT = REFERENCE) else '0';
end architecture rtl;