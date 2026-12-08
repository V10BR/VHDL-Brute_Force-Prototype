--step_timer
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
-- A placa Terasic DE10-Lite (com FPGA Intel/Altera MAX 10 10M50DAF484C7G) 
--possui dois clocks principais de 50 MHz para a lógica do usuário, além de clocks dedicados de 10 MHz (para PLLs/ADC) e 24 MHz (para o USB-Blaster)

--Esse modulo serve para ao acender a posicao no visor hexadecimal e q seja possivel ver qual indice a placa se encontra em uma velocidade perceptível para o olho humano
-- Para um sinal de 50 MHz, existem 50 milhões de ciclos em um segundo. Então, se contarmos 50 milhões de ciclos, 
--teremos contado exatamente um segundo. O contador lê zero para um desses ciclos, então paramos depois de 49.999.999.

-- Dessa forma para o projeto, se a cada clock um cnt for somado + 1 , quando ele chegar em 49.999999 MHz , significa que passaria 1 segundo.
entity step_timer is 
	generic(
		STEP_CYCLES : integer := 25_000_000
	);
	port(
		 CLOCK, RESET_N : in  std_logic;
       RUN            : in  std_logic;   -- '1' só durante a EXECUÇÃO
       TICK           : out std_logic    -- pulso de 1 ciclo a cada passo
	
	
	);
end step_timer;
architecture rtl of step_timer is
    signal cnt    : integer range 0 to STEP_CYCLES - 1 := 0;  -- contador que registra quantos ciclos de clock já passaram.
    signal tick_r : std_logic := '0';                         -- armazena o pulso que será enviado para a saída.
begin

    process(CLOCK, RESET_N) -- Pega o clock e o reset_n, onde o clock é o relogio da placa
    begin
        if RESET_N = '0' then
            cnt    <= 0;
            tick_r <= '0';

        elsif rising_edge(CLOCK) then
            tick_r <= '0';                       -- Se tiver uma subida do clock, tick_r <= 0 significa que volta ao estado inicial, tick controla o pulso a cada passo.

            if RUN = '1' then -- Se o modulo for chamado no top_level, ou seja, run =1 
                if cnt = STEP_CYCLES - 1 then    -- chegou no fim da contagem dessa forma:
                    cnt    <= 0;						-- O contador volta ao seu estado inicial
                    tick_r <= '1';               -- dá o pulso , indicando para  top_level, que mostre ao usuario na placa qual indice se encotnra
                else
                    cnt <= cnt + 1; -- enquanto nao chegar ao fim da contagem, o contador recebe mais um valor, até chegar à STEP_CYCLES -1
                end if;
            else
                cnt <= 0;                        -- Se run = 0 , significa que nao esta em execucao, dessa forma se mantem parado.
            end if;
        end if;
    end process;

    TICK <= tick_r;

end architecture rtl;