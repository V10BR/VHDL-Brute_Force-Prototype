library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity button_cond is
    generic (
        CLK_FREQ    : integer := 50_000_000;   -- frequência do clock
        DEBOUNCE_MS : integer := 10;           -- tempo que o botão deve ficar estável
        ACTIVE_LOW  : boolean := true          -- botões da DE10-Lite valem 0 quando apertados
    );
    port(
        CLOCK, RESET_N : in  std_logic;
        BTN            : in  std_logic;        -- botão cru, direto do pino
        PULSE          : out std_logic         -- 1 ciclo por aperto
    );
end button_cond;

architecture rtl of button_cond is
    constant MAX_CNT : integer := (CLK_FREQ / 1000) * DEBOUNCE_MS;   -- ciclos em 10 ms

    signal pressed  : std_logic;                          -- '1' = apertado
    signal sync     : std_logic_vector(1 downto 0) := "00";   -- as duas cópias
    signal stable   : std_logic := '0';                   -- valor já confirmado
    signal stable_d : std_logic := '0';                   -- valor confirmado no clock anterior
    signal cnt      : integer range 0 to MAX_CNT := 0;    -- conta o tempo de estabilidade
begin

    -- inverte se o botão for ativo em 0
    pressed <= not BTN when ACTIVE_LOW else BTN;

    process(CLOCK, RESET_N)
    begin
        if RESET_N = '0' then
            sync     <= "00";
            stable   <= '0';
            stable_d <= '0';
            cnt      <= 0;

        elsif rising_edge(CLOCK) then
            sync     <= sync(0) & pressed;     -- empurra a leitura pela fila de 2 cópias
            stable_d <= stable;                -- lembra o valor anterior

            if sync(1) = stable then           -- leitura igual ao valor confirmado
                cnt <= 0;
            elsif cnt = MAX_CNT - 1 then       -- diferente por 10 ms seguidos
                stable <= sync(1);             -- confirma a mudança
                cnt    <= 0;
            else
                cnt <= cnt + 1;                -- diferente, mas ainda não deu 10 ms
            end if;
        end if;
    end process;

    -- pulso: estável agora em 1 e antes em 0 (subida)
    PULSE <= stable and not stable_d;

end architecture rtl;