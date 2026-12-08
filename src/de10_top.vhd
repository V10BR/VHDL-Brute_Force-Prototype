library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity de10_top is
    port(
        MAX10_CLK1_50 : in  std_logic;                      -- clock de 50 MHz
        KEY           : in  std_logic_vector(1 downto 0);   -- KEY0 = RESET, KEY1 = START/PAUSE
        SW            : in  std_logic_vector(9 downto 0);   -- só SW[2:0] são usadas
        LEDR          : out std_logic_vector(9 downto 0);
        HEX0, HEX1, HEX2, HEX3, HEX4, HEX5 : out std_logic_vector(6 downto 0)
    );
end de10_top;

architecture structural of de10_top is

    -- sinais que saem do top_level
    signal state_s   : std_logic_vector(2 downto 0);
    signal led_ok_s  : std_logic;
    signal cur_data  : std_logic_vector(15 downto 0);

    -- limite escolhido, para mostrar no PREPARO
    signal limit_value : std_logic_vector(6 downto 0);
    signal lim_int     : integer range 0 to 127;
    signal state_int   : integer range 0 to 7;

    -- um dígito (4 bits) e um código de segmentos (7 bits) por display
    signal d0, d1, d2, d3, d4 : std_logic_vector(3 downto 0);
    signal b0, b1, b2, b3, b4 : std_logic_vector(6 downto 0);

    constant BLANK : std_logic_vector(6 downto 0) := "1111111";   -- tudo apagado

begin

    -- núcleo do sistema
    U_CORE : entity work.top_level
        generic map (CLK_FREQ => 50_000_000, STEP_CYCLES => 25_000_000)
        port map (
            CLOCK     => MAX10_CLK1_50,
            RESET_N   => KEY(0),
            START_BTN => SW(8),
            PAUSE_BTN => SW(9),
            SW        => SW(2 downto 0),
            STATE_OUT => state_s,
            LED_OK    => led_ok_s,
            CUR_DATA  => cur_data,
            CUR_INDEX => open
        );

    -- segunda cópia do SEL, só para mostrar o limite no display
    U_SEL_DISP : entity work.limit_decoder
        port map (LIMIT_SEL => SW(2 downto 0), LIMIT_VALUE => limit_value);

    lim_int   <= to_integer(unsigned(limit_value));
    state_int <= to_integer(unsigned(state_s));

    -- escolha dos dígitos
    d0 <= std_logic_vector(to_unsigned(state_int, 4));          -- número do estado

    d1 <= cur_data(3 downto 0);                                 -- último dígito da combinação

    d2 <= std_logic_vector(to_unsigned(lim_int mod 10, 4))        when state_s = "001" else cur_data(7 downto 4);
    d3 <= std_logic_vector(to_unsigned((lim_int / 10) mod 10, 4)) when state_s = "001" else cur_data(11 downto 8);
    d4 <= std_logic_vector(to_unsigned(lim_int / 100, 4))         when state_s = "001" else cur_data(15 downto 12);

    -- decodificadores de 7 segmentos
    U_H0 : entity work.seg7 port map (d0, b0);
    U_H1 : entity work.seg7 port map (d1, b1);
    U_H2 : entity work.seg7 port map (d2, b2);
    U_H3 : entity work.seg7 port map (d3, b3);
    U_H4 : entity work.seg7 port map (d4, b4);

    -- saídas nos displays
    HEX0 <= b0;
    HEX1 <= BLANK when state_s = "001" else b1;
    HEX2 <= b2;
    HEX3 <= b3;
    HEX4 <= BLANK when (state_s = "001" and lim_int < 100) else b4;   -- sem zero à esquerda
    HEX5 <= BLANK;

    -- LEDs
    LEDR(0)          <= led_ok_s;
    LEDR(6 downto 1) <= (others => '0');
    LEDR(9 downto 7) <= state_s;

end architecture structural;