--contador de tentativas, vai contar de 0 ate o limite definido pelo limit_decoder
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity index_counter is
	port(
		CLOCK : in std_logic;
		RESET_N : in std_logic;
		CLEAR : in std_logic; -- vai limpar a contagem se for para outro estado, evitando q ao iniciar um novo mantenha a mesma contagem
		ADVANCE : in std_logic; 
		LIMIT_IN : in std_logic_vector(6 downto 0);
		
		INDEX : out std_logic_vector(6 downto 0);
		LAST: out std_logic
	);
end index_counter;
architecture rtl of index_counter is
    signal idx   : unsigned(6 downto 0) := (others => '0');       -- contagem
    signal limit : unsigned(6 downto 0) := to_unsigned(10, 7);    -- limite guardado
begin

    process(CLOCK, RESET_N)
    begin
        if RESET_N = '0' then                      -- reset: volta ao começo
            idx   <= (others => '0');
            limit <= to_unsigned(10, 7);

        elsif rising_edge(CLOCK) then
            if CLEAR = '1' then                    -- em ESPERA/PREPARO
                idx   <= (others => '0');
                limit <= unsigned(LIMIT_IN);       -- acompanha as chaves
            elsif ADVANCE = '1' then               -- em EXECUÇÃO, a cada passo
                idx <= idx + 1;
            end if;
        end if;
    end process;

    -- última tentativa: índice + 1 chegou no limite (8 bits evita estouro)
    LAST <= '1' when (resize(idx, 8) + 1 >= resize(limit, 8)) else '0';

    INDEX <= std_logic_vector(idx);

end architecture rtl;