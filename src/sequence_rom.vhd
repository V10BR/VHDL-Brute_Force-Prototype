--sequence_rom vai conter todos as combinacoes possiveis
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity sequence_rom is
    port(
        ADDRESS  : in  std_logic_vector(6 downto 0); -- recebe o endereco a ver o valor
        ENABLE   : in  std_logic; -- permite o funcionamento
        DATA_OUT : out std_logic_vector(15 downto 0); -- 
        VALID    : out std_logic
    );
end sequence_rom;

architecture dicionario of sequence_rom is
    type t_rom is array(0 to 127) of std_logic_vector(15 downto 0); -- cria um "dicionario" onde cada indice contem uma combinacao

    constant ROM_DATA : t_rom := (
        0  => x"4829",
        1  => x"9104",
        2  => x"3751",
        3  => x"8260",
        4  => x"1593",
        5  => x"6407",
        6  => x"2984",
        7  => x"7315",
        8  => x"5042",
        9  => x"8691",
        10 => x"1248",
        11 => x"9530",
        12 => x"4076",
        13 => x"6812",
        14 => x"2359",
        15 => x"7941",
        16 => x"3185",
        17 => x"8427",
        18 => x"5703",
        19 => x"0964",
        20 => x"6218",
        21 => x"1845",
        22 => x"9372",
        23 => x"4609",
        24 => x"7153",
        25 => x"2890",
        26 => x"5436",
        27 => x"8014",
        28 => x"3678",
        29 => x"9241",
        30 => x"1905",
        31 => x"6582",
        32 => x"4329",
        33 => x"7860",
        34 => x"0417",
        35 => x"5934",
        36 => x"8172",
        37 => x"2658",
        38 => x"9043",
        39 => x"3521",
        40 => x"6794",
        41 => x"1380",
        42 => x"7406",
        43 => x"4952",
        44 => x"8219",
        45 => x"2067",
        46 => x"5831",
        47 => x"9645",
        48 => x"3198",
        49 => x"6470",
        50 => x"0823",
        51 => x"7519",
        52 => x"4286",
        53 => x"8901",
        54 => x"1743",
        55 => x"5368",
        56 => x"9127",
        57 => x"2495",
        58 => x"6034",
        59 => x"3872",
        60 => x"8510",
        61 => x"4769",
        62 => x"1082",
        63 => x"7935",
        64 => x"5204",
        65 => x"9458",
        66 => x"2613",
        67 => x"6847",
        68 => x"3390",
        69 => x"8726",
        70 => x"0541",
        71 => x"4189",
        72 => x"7602",
        73 => x"1954",
        74 => x"5078",
        75 => x"9316",
        76 => x"2843",
        77 => x"6190",
        78 => x"3425",
        79 => x"8671",
        80 => x"4908",
        81 => x"7234",
        82 => x"1569",
        83 => x"5812",
        84 => x"9047",
        85 => x"2385",
        86 => x"6720",
        87 => x"3951",
        88 => x"8463",
        89 => x"0197",
        90 => x"4532",
        91 => x"7806",
        92 => x"1648",
        93 => x"5291",
        94 => x"9714",
        95 => x"2083",
        96 => x"6457",
        97 => x"3129",
        98 => x"8970",
        99 => x"5638",
        others => x"0000"
    );
begin

    process(ADDRESS, ENABLE)
    begin
        -- Valores padrão 
        DATA_OUT <= (others => '0');
        VALID    <= '0';

        if ENABLE = '1' then -- se enable true
            if unsigned(ADDRESS) <= 99 then -- e o endereço 
                DATA_OUT <= ROM_DATA(to_integer(unsigned(ADDRESS)));
                VALID    <= '1';
            end if;
        end if;
    end process;
end architecture dicionario;