
--------------------------------------------------------------------------------
-- Self-checking testbench for top_level
-- Simulation only (NOT for Quartus synthesis).
--
-- CLK_FREQ    = 1000 -> debounce reduzido
-- STEP_CYCLES = 60   -> um passo a cada 60 ciclos
--
-- Busca final: ate 100 tentativas (indices 0 a 99).
-- A busca termina quando encontra a senha ou esgota as tentativas.
--------------------------------------------------------------------------------

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_fpga_brute_force is
end tb_fpga_brute_force;

architecture sim of tb_fpga_brute_force is

    constant T_CLK : time := 20 ns;

    signal CLOCK     : std_logic := '0';
    signal RESET_N   : std_logic := '0';
    signal START_BTN : std_logic := '1';
    signal PAUSE_BTN : std_logic := '1';
    signal SW        : std_logic_vector(2 downto 0) := "111";

    signal STATE_OUT : std_logic_vector(2 downto 0);
    signal LED_OK    : std_logic;
    signal CUR_DATA  : std_logic_vector(15 downto 0);
    signal REF_DATA  : std_logic_vector(15 downto 0);
    signal CUR_INDEX : std_logic_vector(6 downto 0);

    signal fim : boolean := false;

    -- Espera n ciclos de clock
    procedure espera(n : integer) is
    begin
        for i in 1 to n loop
            wait until rising_edge(CLOCK);
        end loop;
    end procedure;

    -- Pressiona e solta um botao ativo em nivel baixo
    procedure aperta(signal btn : out std_logic) is
    begin
        btn <= '0';
        espera(20);

        btn <= '1';
        espera(20);
    end procedure;

begin

    --------------------------------------------------------------------------
    -- DUT: circuito que sera testado
    --------------------------------------------------------------------------

    dut : entity work.top_level
        generic map (
            CLK_FREQ    => 1000,
            STEP_CYCLES => 60
        )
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

    --------------------------------------------------------------------------
    -- Gerador de clock: periodo de 20 ns
    --------------------------------------------------------------------------

    clk_proc : process
    begin
        while not fim loop
            CLOCK <= '0';
            wait for T_CLK / 2;

            CLOCK <= '1';
            wait for T_CLK / 2;
        end loop;

        wait;
    end process;

    --------------------------------------------------------------------------
    -- Processo principal de testes
    --------------------------------------------------------------------------

    estimulo : process

        variable n_err   : integer := 0;
        variable ref_ini : std_logic_vector(15 downto 0);
        variable idx_ant : integer;
        variable good_d  : integer := 3;

        -- Verifica resultados
        procedure check(c : boolean; msg : string) is
        begin
            if not c then
                report "FALHOU: " & msg severity error;
                n_err := n_err + 1;
            end if;
        end procedure;

        -- Converte indice para inteiro
        function idx return integer is
        begin
            return to_integer(unsigned(CUR_INDEX));
        end function;

        -- Reinicia o circuito
        procedure do_reset is
        begin
            RESET_N <= '0';
            espera(5);

            RESET_N <= '1';
            espera(3);
        end procedure;

        -- Inicia o sistema:
        -- primeiro START -> PREPARO
        -- segundo START -> EXECUCAO
        procedure executa(d : integer) is
        begin
            do_reset;

            aperta(START_BTN);
            espera(d);

            aperta(START_BTN);
        end procedure;

        -- Aguarda FINALIZADO ou atinge o limite de ciclos
        procedure espera_fim(max : integer) is
            variable i : integer := 0;
        begin
            while STATE_OUT /= "100" and i < max loop
                espera(1);
                i := i + 1;
            end loop;
        end procedure;

        -- Aguarda o indice desejado
        procedure espera_idx(target : integer; max : integer) is
            variable i : integer := 0;
        begin
            while idx < target and i < max loop
                espera(1);
                i := i + 1;
            end loop;
        end procedure;

    begin

        report "====================================" severity note;
        report "INICIANDO TESTES" severity note;
        report "====================================" severity note;

        ----------------------------------------------------------------------
        -- T1: RESET E ESTADO INICIAL
        ----------------------------------------------------------------------

        SW <= "111";

        do_reset;

        check(STATE_OUT = "000",
              "T1: estado inicial deveria ser ESPERA");

        check(LED_OK = '0',
              "T1: LED deveria estar apagado");

        check(idx = 0,
              "T1: indice inicial deveria ser zero");

        check(CUR_DATA = x"4829",
              "T1: posicao zero da ROM deveria ser 4829");

        report "T1: RESET OK" severity note;

        ----------------------------------------------------------------------
        -- T12: RUIDO NO BOTAO
        ----------------------------------------------------------------------

        START_BTN <= '0';
        espera(3);

        START_BTN <= '1';
        espera(40);

        check(STATE_OUT = "000",
              "T12: ruido alterou o estado");

        report "T12: RUIDO OK" severity note;

        ----------------------------------------------------------------------
        -- T2: PRIMEIRO START -> PREPARO
        ----------------------------------------------------------------------

        aperta(START_BTN);

        check(STATE_OUT = "001",
              "T2: deveria entrar em PREPARO");

        report "T2: PREPARO OK" severity note;

        ----------------------------------------------------------------------
        -- T3: PERMANECE EM PREPARO
        ----------------------------------------------------------------------

        espera(60);

        check(STATE_OUT = "001",
              "T3: saiu de PREPARO sem comando");

        report "T3: PERMANENCIA EM PREPARO OK" severity note;

        ----------------------------------------------------------------------
        -- T4: SEGUNDO START -> EXECUCAO
        ----------------------------------------------------------------------

        executa(good_d);

        check(STATE_OUT = "010",
              "T4: deveria entrar em EXECUCAO");

        check(idx = 0,
              "T4: indice deveria iniciar em zero");

        ref_ini := REF_DATA;

        espera(30);

        check(REF_DATA = ref_ini,
              "T4: senha mudou durante a execucao");

        report "T4: EXECUCAO OK" severity note;

        ----------------------------------------------------------------------
        -- T5: AVANCO DO INDICE
        ----------------------------------------------------------------------

        for i in 1 to 3 loop

            espera_idx(i, 100);

            check(idx = i,
                  "T5: indice deveria ser " & integer'image(i));

        end loop;

        report "T5: AVANCO DO INDICE OK" severity note;

        ----------------------------------------------------------------------
        -- T6: PAUSA E RETOMADA
        ----------------------------------------------------------------------

        aperta(PAUSE_BTN);

        check(STATE_OUT = "011",
              "T6: deveria entrar em PAUSA");

        idx_ant := idx;

        espera(250);

        check(idx = idx_ant,
              "T6: indice mudou durante a pausa");

        check(STATE_OUT = "011",
              "T6: saiu de PAUSA sem comando");

        aperta(PAUSE_BTN);

        check(STATE_OUT = "010",
              "T6: nao retomou EXECUCAO");

        espera_idx(idx_ant + 1, 200);

        check(idx >= idx_ant + 1,
              "T6: nao retomou o avanco do indice");

        report "T6: PAUSA E RETOMADA OK" severity note;

        ----------------------------------------------------------------------
        -- T7: ENCONTRAR SENHA COM LIMITE DE 100
        ----------------------------------------------------------------------

        espera_fim(12000);

        check(STATE_OUT = "100",
              "T7: nao chegou em FINALIZADO");

        check(LED_OK = '1',
              "T7: LED deveria estar aceso");

        check(CUR_DATA = REF_DATA,
              "T7: combinacoes diferentes");

        idx_ant := idx;

        espera(200);

        check(idx = idx_ant,
              "T7: indice mudou depois de FINALIZADO");

        check(LED_OK = '1',
              "T7: LED apagou depois de FINALIZADO");

        report "T7: SENHA ENCONTRADA OK" severity note;

        ----------------------------------------------------------------------
        -- T9: BOTOES IGNORADOS EM FINALIZADO
        ----------------------------------------------------------------------

        aperta(START_BTN);
        aperta(PAUSE_BTN);

        check(STATE_OUT = "100",
              "T9: saiu de FINALIZADO");

        check(LED_OK = '1',
              "T9: LED mudou em FINALIZADO");

        report "T9: BOTOES IGNORADOS OK" severity note;

        ----------------------------------------------------------------------
        -- T10: RESET EM DIFERENTES ESTADOS
        ----------------------------------------------------------------------

        -- Reset em FINALIZADO
        do_reset;

        check(STATE_OUT = "000",
              "T10: reset em FINALIZADO falhou");

        check(LED_OK = '0',
              "T10: LED nao apagou");

        check(idx = 0,
              "T10: indice nao zerou");

        -- Reset em EXECUCAO
        executa(good_d);

        espera(100);

        do_reset;

        check(STATE_OUT = "000",
              "T10: reset em EXECUCAO falhou");

        check(idx = 0,
              "T10: indice nao zerou em EXECUCAO");

        -- Reset em PAUSA
        executa(good_d);

        aperta(PAUSE_BTN);

        check(STATE_OUT = "011",
              "T10: nao conseguiu entrar em PAUSA");

        do_reset;

        check(STATE_OUT = "000",
              "T10: reset em PAUSA falhou");

        report "T10: RESET EM DIFERENTES ESTADOS OK" severity note;

        ----------------------------------------------------------------------
        -- T8: UMA BUSCA DE ATE 100 COMBINACOES
        ----------------------------------------------------------------------

        SW <= "111"; -- limite de 100 tentativas

        report "====================================" severity note;
        report "T8: INICIANDO BUSCA DE 100 COMBINACOES" severity note;
        report "====================================" severity note;

        executa(good_d);

        -- 100 tentativas, com 60 ciclos por passo.
        -- Margem adicional para debounce e transicoes da FSM.
        espera_fim(12000);

        check(STATE_OUT = "100",
              "T8: busca nao chegou em FINALIZADO");

        if LED_OK = '1' then

            report "T8: SENHA ENCONTRADA!" severity note;

            check(CUR_DATA = REF_DATA,
                  "T8: combinacao encontrada diferente da referencia");

            check(idx <= 99,
                  "T8: encontrou a senha depois de 100 tentativas");

            report "T8: busca encerrada por sucesso" severity note;

        else

            report "T8: 100 TENTATIVAS ESGOTADAS SEM SUCESSO"
                severity warning;

            check(idx = 99,
                  "T8: contador deveria parar no indice 99");

        end if;

        ----------------------------------------------------------------------
        -- RESULTADO FINAL
        ----------------------------------------------------------------------

        report "====================================" severity note;

        if n_err = 0 then

            report "TODOS OS TESTES PASSARAM" severity note;

        else

            report integer'image(n_err) &
                   " TESTE(S) FALHARAM" severity error;

        end if;

        report "SIMULACAO ENCERRADA" severity note;

        fim <= true;

        wait;

    end process;

end architecture sim;
