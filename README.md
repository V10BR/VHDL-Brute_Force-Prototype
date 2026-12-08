# Controlled Sequence Generator with Attempt Counter (FPGA / VHDL)

An educational brute-force search simulator developed in VHDL for the **DE10-Lite (Intel MAX 10)** FPGA board.

Everything runs directly on the FPGA in an isolated environment, with no connection to any real-world system. The circuit generates a secret combination and checks a list of 100 combinations, one at a time, until it finds the secret or reaches the user-defined attempt limit.

**Status:** In development. Simulation and hardware testing are still ongoing.

## How It Works

1. **IDLE:** The system waits for the START button.
2. **SETUP:** The user selects the attempt limit using switches `SW[2:0]` (10, 20, 30, 40, 50, 60, 80, or 100). The selected value is displayed while a 7-bit LFSR continuously generates values.
3. **EXECUTION:** When START is pressed again, the secret combination is frozen. Every 0.5 seconds, the counter advances to the next entry in the list, and the comparator checks whether the current combination matches the secret.
4. **PAUSE:** Pressing the button pauses the search while preserving the current position. Pressing it again resumes the search from where it stopped.
5. **FINISHED:** The search ends when the secret is found (LED ON) or when the attempt limit is reached (LED OFF). Only RESET returns the system to IDLE.

The probability of finding the secret depends on the selected attempt limit. For example, with a limit of 10 attempts, the probability of success is 10%.

## State Machine

```mermaid
stateDiagram-v2
    [*] --> IDLE
    IDLE --> SETUP: START
    SETUP --> EXECUTION: START
    EXECUTION --> PAUSE: PAUSE
    PAUSE --> EXECUTION: PAUSE
    EXECUTION --> FINISHED: STEP and (MATCH or LAST)
    FINISHED --> [*]
```

RESET (`KEY0`) returns the system to IDLE from any state.

## Board Controls

| Component | Function |
|---|---|
| `KEY0` | RESET (active low) |
| `KEY1` | START / PAUSE |
| `SW[2:0]` | Attempt limit selection |
| `LEDR[0]` | Turns ON when the secret combination is found |
| `LEDR[9:7]` | FSM state in binary |
| `HEX0` | Current state (0 IDLE, 1 SETUP, 2 EXECUTION, 3 PAUSE, 4 FINISHED) |
| `HEX4` to `HEX1` | Current combination in hexadecimal |
| `HEX4` to `HEX2` | Selected attempt limit in decimal during SETUP |

## Project Structure

```text
.
├── src/
│   ├── de10_top.vhd              # Top-level entity (pins, displays and LEDs)
│   ├── top_level.vhd             # Connects all core modules
│   ├── fsm.vhd                   # Finite State Machine (Moore)
│   ├── button_cond.vhd           # Button synchronization, debouncing and pulse generation
│   ├── limit_decoder.vhd         # Switches to attempt limit conversion
│   ├── index_counter.vhd         # Attempt counter
│   ├── rng.vhd                   # LFSR-based secret generator
│   ├── sequence_rom.vhd          # List of 100 combinations
│   ├── verifier.vhd               # Compares current and secret combinations
│   ├── step_timer.vhd            # Generates a 0.5-second execution pulse
│   └── seg7.vhd                  # 7-segment display decoder
├── tb/
│   └── tb_fpga_brute_force.vhd   # Testbench (simulation only)
└── docs/
    └── report.pdf
```

## Modules

| Module | Description |
|---|---|
| `fsm` | Controls the system states and generates `CFG_EN`, `RUN` and `FOUND` signals. |
| `button_cond` | 2-stage synchronizer, 10 ms debounce filter and 1-cycle pulse generator. |
| `limit_decoder` | Converts `SW[2:0]` into an attempt limit: 10, 20, 30, 40, 50, 60, 80 or 100. |
| `index_counter` | Counts attempts and signals the last attempt (`LAST`). |
| `rng` | 7-bit LFSR (x⁷ + x⁶ + 1), with 127 possible non-zero states. The value is frozen on the second START press. |
| `sequence_rom` | Stores 100 16-bit combinations and is used for both the current and secret values. |
| `verifier` | Generates `MATCH` when the current and secret combinations are equal. |
| `step_timer` | Generates execution pulses (`STEP_CYCLES = 25,000,000` at 50 MHz). |

## Building the Project

1. Open **Quartus Prime** and create a project for the DE10-Lite (MAX 10 family).
2. Add the 11 files from the `src/` directory.
3. Set `de10_top` as the **Top-Level Entity**.
4. Import the official DE10-Lite pin assignment file (`.qsf` from Terasic). The design uses `MAX10_CLK1_50`, `KEY`, `SW`, `LEDR` and `HEX0` through `HEX5`.
5. Compile the project and program the board using the USB-Blaster.

**Note:** Do not add the testbench to the Quartus project. It contains simulation-only commands.

## Simulation

The testbench instantiates `top_level` with reduced timing parameters (`CLK_FREQ => 1000` and `STEP_CYCLES => 100`) and checks the expected behavior using `assert` statements.

Run the following commands in ModelSim or Questa:

```bash
vlib work

vcom src/button_cond.vhd src/limit_decoder.vhd src/sequence_rom.vhd src/rng.vhd \
     src/index_counter.vhd src/verifier.vhd src/step_timer.vhd src/fsm.vhd \
     src/top_level.vhd tb/tb_fpga_brute_force.vhd

vsim work.tb_fpga_brute_force

add wave -radix unsigned /tb_fpga_brute_force/*

run -all
```

If any message containing `FAILED` appears in the console, the corresponding test did not pass.

## Known Limitations

- The LFSR is deterministic. Variation between runs depends
