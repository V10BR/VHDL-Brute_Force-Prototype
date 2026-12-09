library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity top_level is
    generic (
        CLK_FREQ    : integer := 50_000_000;
        STEP_CYCLES : integer := 25_000_000
    );
    port(
        CLOCK, RESET_N : in  std_logic;
        START_BTN      : in  std_logic;
        PAUSE_BTN      : in  std_logic;
        SW             : in  std_logic_vector(2 downto 0);

        STATE_OUT      : out std_logic_vector(2 downto 0);
        LED_OK         : out std_logic;
        CUR_DATA       : out std_logic_vector(15 downto 0);
        REF_DATA       : out std_logic_vector(15 downto 0);
        CUR_INDEX      : out std_logic_vector(6 downto 0)
    );
end top_level;

architecture structural of top_level is
    signal start_p, pause_p : std_logic;
    signal limit_value      : std_logic_vector(6 downto 0);

    signal state_s          : std_logic_vector(2 downto 0);
    signal cfg_en, run_s    : std_logic;
    signal found_s          : std_logic;

    signal tick_s, last_s   : std_logic;
    signal advance_s        : std_logic;
    signal match_s          : std_logic;

    signal idx_s, ref_idx_s : std_logic_vector(6 downto 0);
    signal cur_data_s       : std_logic_vector(15 downto 0);
    signal ref_data_s       : std_logic_vector(15 downto 0);
    signal cur_valid        : std_logic;
begin

  U_BTN_START : entity work.button_cond
       generic map (CLK_FREQ => CLK_FREQ)
        port map (CLOCK, RESET_N, START_BTN, start_p);

   U_BTN_PAUSE : entity work.button_cond
       generic map (CLK_FREQ => CLK_FREQ)
       port map (CLOCK, RESET_N, PAUSE_BTN, pause_p);

   U_SEL : entity work.limit_decoder
        port map (LIMIT_SEL => SW, LIMIT_VALUE => limit_value);

    U_FSM : entity work.fsm
        port map (
            CLOCK     => CLOCK,
            RESET_N   => RESET_N,
            START     => start_p,
            PAUSE     => pause_p,
            STEP      => tick_s,
            MATCH     => match_s,       -- agora vem do verifier
            LAST      => last_s,
            STATE_OUT => state_s,
            CFG_EN    => cfg_en,
            RUN       => run_s,
            FOUND     => found_s        -- agora é usado
        );

    U_TIMER : entity work.step_timer
        generic map (STEP_CYCLES => STEP_CYCLES)
        port map (CLOCK, RESET_N, run_s, tick_s);

    -- o contador não avança se já achou a senha
    advance_s <= '1' when (run_s = '1' and tick_s = '1' and match_s = '0' and pause_p = '0') else '0';

    U_CNT : entity work.index_counter
        port map (
            CLOCK    => CLOCK,
            RESET_N  => RESET_N,
            CLEAR    => cfg_en,
            ADVANCE  => advance_s,
            LIMIT_IN => limit_value,
            INDEX    => idx_s,
            LAST     => last_s
        );

    -- sorteia a posição da senha (congela quando cfg_en cai)
    U_RNG : entity work.rng
      port map (CLOCK, RESET_N, cfg_en, ref_idx_s);

    -- ROM da combinação ATUAL
    U_ROM_CUR : entity work.sequence_rom
        port map (
            ADDRESS  => idx_s,
            ENABLE   => '1',
            DATA_OUT => cur_data_s,
            VALID    => cur_valid
        );

    -- ROM da combinação da SENHA (mesma tabela, outro endereço)
    U_ROM_REF : entity work.sequence_rom
        port map (
            ADDRESS  => ref_idx_s,
            ENABLE   => '1',
            DATA_OUT => ref_data_s,
            VALID    => open
        );

   U_VER : entity work.verifier
        port map (
          CURRENT   => cur_data_s,
          REFERENCE => ref_data_s,
           ENABLE    => cur_valid,
           MATCH     => match_s
       );

    STATE_OUT <= state_s;
    LED_OK    <= found_s;                -- aceso só se achou a senha
    CUR_DATA  <= cur_data_s;
    REF_DATA  <= ref_data_s;
    CUR_INDEX <= idx_s;

end architecture structural;
