--------------------------------------------------------------------------------
-- Self-checking testbench for top_level (simulation only, NOT for Quartus).
--
-- Reduced timing so the simulation is short:
--   CLK_FREQ    = 1000 -> button debounce = 10 clock cycles
--   STEP_CYCLES = 60   -> one search step every 60 clock cycles
--
-- Test numbers (T1..T12) match the test plan table in the report.
-- A failed check prints "FALHOU: ..." in the console; the last message tells
-- how many checks failed.
--------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_fpga_brute_force is        -- empty: a testbench has no ports
end tb_fpga_brute_force;

architecture sim of tb_fpga_brute_force is

    constant T_CLK : time := 20 ns;  -- 50 MHz

    signal CLOCK     : std_logic := '0';
    signal RESET_N   : std_logic := '0';
    signal START_BTN : std_logic := '1';   -- buttons released = '1' (active low)
    signal PAUSE_BTN : std_logic := '1';
    signal SW        : std_logic_vector(2 downto 0) := "111";
    signal STATE_OUT : std_logic_vector(2 downto 0);
    signal LED_OK    : std_logic;
    signal CUR_DATA  : std_logic_vector(15 downto 0);
    signal REF_DATA  : std_logic_vector(15 downto 0);
    signal CUR_INDEX : std_logic_vector(6 downto 0);

    signal fim : boolean := false;   -- stops the clock generator

    -- wait n rising edges of the clock
    procedure espera(n : integer) is
    begin
        for i in 1 to n loop
            wait until rising_edge(CLOCK);
        end loop;
    end procedure;

    -- press and release a button (20 cycles pressed, 20 cycles released).
    -- 20 cycles is longer than the debounce time, so the press is accepted.
    procedure aperta(signal btn : out std_logic) is
    begin
        btn <= '0';
        espera(20);
        btn <= '1';
        espera(20);
    end procedure;

    -- true if d is one of the first 8 words of sequence_rom.
    -- Used to avoid secrets that would end the search too early.
    function early(d : std_logic_vector(15 downto 0)) return boolean is
    begin
        return d = x"4829" or d = x"9104" or d = x"3751" or d = x"8260" or
               d = x"1593" or d = x"6407" or d = x"2984" or d = x"7315";
    end function;

begin

    -- circuit under test, with reduced times
    dut : entity work.top_level
        generic map (CLK_FREQ => 1000, STEP_CYCLES => 60)
        port map (
            CLOCK     => CLOCK,
            RESET_N   => RESET_N,
            START_BTN => START_BTN,
            PAUSE_BTN => PAUSE_BTN,
            SW        => SW,
            STATE_OUT => STATE_OUT,
            LED_OK    => LED_OK,
            CUR_DATA  => CUR_DATA,
            REF_DATA  => REF_DATA,
            CUR_INDEX => CUR_INDEX
        );

    -- clock generator
    clk_proc : process
    begin
        while not fim loop
            CLOCK <= '0';  wait for T_CLK / 2;
            CLOCK <= '1';  wait for T_CLK / 2;
        end loop;
        wait;
    end process;

    -- tests
    estimulo : process
        variable n_err   : integer := 0;
        variable found   : boolean := false;
        variable good_d  : integer := 3;
        variable ref_ini : std_logic_vector(15 downto 0);
        variable idx_ant : integer;
        variable n_ok    : integer := 0;   -- T8: runs that found the secret
        variable n_fail  : integer := 0;   -- T8: runs that hit the limit
        variable saw_last: boolean := false;

        procedure check(c : boolean; msg : string) is
        begin
            if not c then
                report "FALHOU: " & msg severity error;
                n_err := n_err + 1;
            end if;
        end procedure;

        function idx return integer is
        begin
            return to_integer(unsigned(CUR_INDEX));
        end function;

        procedure do_reset is
        begin
            RESET_N <= '0';
            espera(5);
            RESET_N <= '1';
            espera(3);
        end procedure;

        -- reset, first START (PREPARO), wait d cycles, second START (EXECUCAO).
        -- Changing d changes the moment the secret is frozen.
        procedure executa(d : integer) is
        begin
            do_reset;
            aperta(START_BTN);
            espera(d);
            aperta(START_BTN);
        end procedure;

        -- wait until FINALIZADO (state 100) or until max cycles pass
        procedure espera_fim(max : integer) is
            variable i : integer := 0;
        begin
            while STATE_OUT /= "100" and i < max loop
                espera(1);
                i := i + 1;
            end loop;
        end procedure;

        -- wait until the index reaches target or until max cycles pass
        procedure espera_idx(target : integer; max : integer) is
            variable i : integer := 0;
        begin
            while idx < target and i < max loop
                espera(1);
                i := i + 1;
            end loop;
        end procedure;

    begin
        report "Starting tests" severity note;
        SW <= "111";                                  -- limit 100

        ------------------------------------------------------------------
        -- T1: reset and initial state
        ------------------------------------------------------------------
        do_reset;
        check(STATE_OUT = "000", "T1: state after reset should be ESPERA (000)");
        check(LED_OK = '0',      "T1: LED should be off after reset");
        check(idx = 0,           "T1: index should be 0 after reset");
        check(CUR_DATA = x"4829","T1: ROM position 0 should be 4829");

        ------------------------------------------------------------------
        -- T12: button noise shorter than the debounce time is ignored
        ------------------------------------------------------------------
        START_BTN <= '0';  espera(3);  START_BTN <= '1';
        espera(40);
        check(STATE_OUT = "000", "T12: noise on the button changed the state");

        ------------------------------------------------------------------
        -- T2: START in ESPERA goes to PREPARO
        ------------------------------------------------------------------
        aperta(START_BTN);
        check(STATE_OUT = "001", "T2: should be in PREPARO (001)");

        ------------------------------------------------------------------
        -- T3: without buttons, stays in PREPARO
        ------------------------------------------------------------------
        espera(60);
        check(STATE_OUT = "001", "T3: left PREPARO without a button press");

        ------------------------------------------------------------------
        -- T4: second START goes to EXECUCAO and the secret is frozen.
        -- Retries with different delays until the secret is not in the
        -- first 8 ROM positions (needed by T5 and T6).
        ------------------------------------------------------------------
        found := false;
        for k in 0 to 60 loop
            executa(3 + 5 * k);
            if not early(REF_DATA) then
                found  := true;
                good_d := 3 + 5 * k;
                exit;
            end if;
        end loop;
        check(found, "T4: could not get a secret outside the first 8 positions");
        check(STATE_OUT = "010", "T4: should be in EXECUCAO (010)");
        check(idx = 0,           "T4: index should start at 0");
        ref_ini := REF_DATA;
        espera(30);
        check(REF_DATA = ref_ini, "T4: secret changed during execution");

        ------------------------------------------------------------------
        -- T5: the index goes up by 1 at each step
        ------------------------------------------------------------------
        for i in 1 to 3 loop
            espera_idx(i, 100);
            check(idx = i, "T5: index should be " & integer'image(i));
        end loop;

        ------------------------------------------------------------------
        -- T6: PAUSE freezes the index, second PAUSE resumes
        ------------------------------------------------------------------
        aperta(PAUSE_BTN);
        check(STATE_OUT = "011", "T6: should be in PAUSA (011)");
        idx_ant := idx;
        espera(250);
        check(idx = idx_ant,     "T6: index changed during the pause");
        check(STATE_OUT = "011", "T6: left PAUSA without a button press");

        aperta(PAUSE_BTN);
        check(STATE_OUT = "010", "T6: did not go back to EXECUCAO");
        espera_idx(idx_ant + 1, 200);
        check(idx >= idx_ant + 1, "T6: did not resume from where it stopped");

        ------------------------------------------------------------------
        -- T7: limit 100 always finds the secret
        ------------------------------------------------------------------
        espera_fim(12000);
        check(STATE_OUT = "100",   "T7: did not reach FINALIZADO");
        check(LED_OK = '1',        "T7: LED should be on");
        check(CUR_DATA = REF_DATA, "T7: current and secret combinations differ");
        idx_ant := idx;
        espera(200);
        check(idx = idx_ant, "T7: index changed after FINALIZADO");
        check(LED_OK = '1',  "T7: LED turned off after FINALIZADO");

        ------------------------------------------------------------------
        -- T9: buttons are ignored in FINALIZADO
        ------------------------------------------------------------------
        aperta(START_BTN);
        aperta(PAUSE_BTN);
        check(STATE_OUT = "100", "T9: left FINALIZADO with a button");
        check(LED_OK = '1',      "T9: LED changed in FINALIZADO");

        ------------------------------------------------------------------
        -- T10: reset has priority in every state
        ------------------------------------------------------------------
        do_reset;                                        -- from FINALIZADO
        check(STATE_OUT = "000", "T10: reset from FINALIZADO failed");
        check(LED_OK = '0',      "T10: LED did not turn off");
        check(idx = 0,           "T10: index did not clear");

        executa(good_d);                                 -- from EXECUCAO
        espera(100);
        do_reset;
        check(STATE_OUT = "000", "T10: reset from EXECUCAO failed");
        check(idx = 0,           "T10: index did not clear (EXECUCAO)");

        executa(good_d);                                 -- from PAUSA
        aperta(PAUSE_BTN);
        check(STATE_OUT = "011", "T10: could not reach PAUSA");
        do_reset;
        check(STATE_OUT = "000", "T10: reset from PAUSA failed");

        ------------------------------------------------------------------
        -- T8 and T11: limit 10, many different secrets.
        -- Either the secret is found within 10 tries (LED on, index <= 9),
        -- or the search stops at index 9 with the LED off.
        -- T11 is the case where the secret is exactly at index 9.
        ------------------------------------------------------------------
        SW <= "000";                                     -- limit 10
        for d in 0 to 130 loop
            executa(d);
            espera_fim(2000);
            check(STATE_OUT = "100", "T8: did not reach FINALIZADO (d=" & integer'image(d) & ")");
            if LED_OK = '1' then
                check(CUR_DATA = REF_DATA, "T8: LED on but combinations differ");
                check(idx <= 9,            "T8: found after the limit of 10 tries");
                if idx = 9 then
                    saw_last := true;                    -- T11 case
                end if;
                n_ok := n_ok + 1;
            else
                check(idx = 9,              "T8: without success it should stop at index 9");
                check(CUR_DATA /= REF_DATA, "T8: LED off but combinations are equal");
                n_fail := n_fail + 1;
            end if;
        end loop;
        report "T8: found the secret in " & integer'image(n_ok) &
               " runs and hit the limit in " & integer'image(n_fail) & " runs" severity note;
        check(n_ok > 0 and n_fail > 0, "T8: expected both outcomes in the 131 runs");
        if not saw_last then
            report "T11 was not exercised in this run (no secret at index 9)" severity warning;
        end if;

        ------------------------------------------------------------------
        if n_err = 0 then
            report "ALL TESTS PASSED" severity note;
        else
            report integer'image(n_err) & " check(s) FAILED, see the messages above" severity error;
        end if;

        fim <= true;
        wait;
    end process;

end architecture sim;
