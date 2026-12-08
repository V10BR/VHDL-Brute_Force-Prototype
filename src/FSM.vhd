--FSM
----- ESPERA -> PREPARO -> EXECUTANDO -> PRONTO
						---     |
						--      > PAUSA
						
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity FSM is 
	port(
	     CLOCK, RESET_N : in  std_logic;
        START, PAUSE   : in  std_logic;  -- pulsos de 1 ciclo
        STEP           : in  std_logic;  -- passo de execução
        MATCH          : in  std_logic;  -- verificador achou
        LAST           : in  std_logic;  -- índice atual é a última tentativa

        STATE_OUT      : out std_logic_vector(2 downto 0);
        CFG_EN         : out std_logic;  -- ESPERA ou PREPARO: zera contador e lê switches
        RUN            : out std_logic;  -- EXECUÇÃO
        FOUND          : out std_logic   -- terminou com sucesso
	);
end FSM;

architecture funcionamento of FSM is
	type state_type is (ESPERA, PREPARO, EXECUCAO, PAUSA, FINALIZADO);
    signal estado    : state_type := ESPERA;
    signal found_reg : std_logic  := '0';
	 
begin

    process(CLOCK, RESET_N)
    begin
        if RESET_N = '0' then
            estado    <= ESPERA;
            found_reg <= '0';

        elsif rising_edge(CLOCK) then --A cada subida de clock
            case estado is -- verifica qual estado se encontra
                when ESPERA => -- se tiver em espera
                    if START = '1' then -- e start for apertado
                        estado <= PREPARO; -- passa do espera parao estado preparo
                    end if;

                when PREPARO => -- se tiver em estado
                    if START = '1' then -- e start for true
                        estado <= EXECUCAO; -- passa para a execucao
                    end if;

                when EXECUCAO => -- se tiver emexecucao
                    if PAUSE = '1' then -- e for apertado pause
                        estado <= PAUSA; -- estado -> pause
                    elsif STEP = '1' then -- senao, e step=1
                        if MATCH = '1' then -- ve se foi encontrado o valor
                            found_reg <= '1'; -- como foi , atribui 1 ao foud_reg
                            estado    <= FINALIZADO; -- estado vai para finalziado
                        elsif LAST = '1' then -- se tiver no ultimo valor
                            estado    <= FINALIZADO; -- mostra q foi finalizado
                        end if;
                    end if;

                when PAUSA => -- quando tiver em pausa
                    if PAUSE = '1' then
                        estado <= EXECUCAO; -- apertar novamente o botao de pause, vai para execucao
                    end if;

                when FINALIZADO =>
                    null;  -- placa nao tem nada, so resetar o  valor para voltar ao inicio
            end case;
        end if;
    end process;

    -- Saídas (Moore)
    with estado select -- saidas em binario para o top_level
        STATE_OUT <= "000" when ESPERA,
                     "001" when PREPARO,
                     "010" when EXECUCAO,
                     "011" when PAUSA,
                     "100" when FINALIZADO;

    CFG_EN <= '1' when (estado = ESPERA or estado = PREPARO) else '0'; 
    RUN    <= '1' when estado = EXECUCAO else '0'; -- mostra q ta sendo executado a procura para o top_level, indo para 1
    FOUND  <= found_reg; -- mostra q achou

end architecture funcionamento;