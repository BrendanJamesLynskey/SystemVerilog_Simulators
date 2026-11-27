# Free SystemVerilog Simulators — What Actually Runs

An interactive presentation comparing the free SystemVerilog tools — Icarus Verilog, Verilator, the AMD Vivado simulator (xsim), Questa–Altera FPGA Starter Edition and the slang front end, plus Yosys for the synthesis subset — construct by construct. It grew out of putting the nineteen coding challenges in three interview-preparation repositories through every available tool and recording each error message.

**Author**: Brendan Lynskey 2026

## ▶ [Open the Presentation](https://brendanjameslynskey.github.io/SystemVerilog_Simulators/)

> **Setup:** Enable GitHub Pages (Settings → Pages → Deploy from `main` branch, `/ (root)` directory).

---

## Contents

| # | Slide | What it covers |
|---|-------|----------------|
| 02 | Parsing is not simulating | Nineteen challenges: six did not compile, eleven compiled but failed when first run — GELU, FIR, AXI DMA, MAC unit, softmax, KV cache and others |
| 03 | The five tools | Versions, licences and what each tool is |
| 04 | The support matrix | Nineteen language features × four simulators, every cell tagged observed / documented / widely known |
| 05 | Which simulator runs my testbench? | Interactive: tick the features a testbench uses and get a verdict per simulator |
| 06 | Verilator 5.020 | Eight real failures with their exact messages and workarounds |
| 07 | Icarus Verilog 12 | Five real failures, plus the `always @(*)` workarounds already used in the RTL projects |
| 08 | Vivado simulator (xsim) | UG900 support list, plus six limitations observed with xsim 2025.2 and their workarounds |
| 09 | Questa–Altera Starter | Why the free licence rules out randomisation and covergroups |
| 10 | slang | What a full front end catches, and what it cannot |
| 11 | Code every tool should reject | Eleven language mistakes found in the challenges, with fixes |
| 12 | Testbench timing bugs | Driving on the sampling edge, hard-coded latency, missed pulses, concurrent tests |
| 13 | Where the challenges stand | All nineteen pass (nine in Verilator, ten in xsim): what blocks the other tools and what was fixed |
| 14 | Choosing a simulator | Which tool for which job; disk space and HDD vs SSD for Vivado |
| 15 | Set-up recipes | slang, rootless Verilator, Icarus, and command-line xsim with DPI-C |
| 16 | Measured under an automated agent | Verilator 5.048 vs Icarus 12.0 wall times on the same cocotb benches (1.8x to 7.5x), checker sources needed in the Verilator coverage run, and the Icarus 12 `tri1` pull-up quirk with a minimal reproduction |
| 17 | The synthesis subset | Eight constructs (return, header import, struct literal, select on a call, `inside`, negated size cast, packed 2-D write, loop-variable part-select) across Icarus, three Verilators, xsim, Vivado synthesis, Yosys (native and slang) and pyslang, with exact messages; netlists of everything Yosys accepted simulated against the intended function. Test files and re-run script in `tests/sv37/` |

## Sources

- **Synthesis-subset constructs (slide 17, 2026-11-27):** the list of eight constructs comes from Julian R. Edwards, *FPGA Design for Low-Latency Trading: From RTL to Tick-to-Trade* (1st ed., 2026), section 3.7 and Table 3.1; the examples are our own. Observed with Icarus Verilog 12.0, Verilator 5.020 / 5.048 / 5.055, Vivado xsim and Vivado synthesis 2025.2, Yosys 0.70+385 (built-in front end and the slang 12.1.0 plugin) and pyslang 12.1.0; files, benches, logs and `run.sh` in [`tests/sv37`](tests/sv37).
- **FPGA_Design_Agent measurements (development tasks, 2026-11-09):** Verilator 5.048 and Icarus Verilog 12.0 under cocotb 2.0.1, run in the agent's sandbox container; slide 16. The `tri1` reproduction was re-run for this deck with Icarus 12.0.
- **Verilator 5.048 re-test (FPGA_Design_Agent brief 04f, 2026-11-01):** a fifth column, filled only for the cells that were re-run: concurrent assertions and `##` sequences now run, constrained random runs when `z3` is on `PATH`, and covergroups are accepted but ignored (`COVERIGN`, no coverage collected). Other cells are unknown for 5.048. cocotb 2 needs Verilator 5.036 or newer, so it does not run on 5.020.
- **Observed (slides 4 to 15):** Icarus Verilog 12.0, Verilator 5.020 (Ubuntu 24.04 package; the 5.048 column only for the cells re-run on 5.048), AMD Vivado simulator (xsim) 2025.2 and pyslang 11.0 (slide 17 uses pyslang 12.1.0 and Verilator 5.020, 5.048 and 5.055 side by side), run on the challenge files in
  [Interview_FPGA](https://github.com/BrendanJamesLynskey/Interview_FPGA),
  [Interview_DSP](https://github.com/BrendanJamesLynskey/Interview_DSP) and
  [Interview_RTL_LLM_Accelerators](https://github.com/BrendanJamesLynskey/Interview_RTL_LLM_Accelerators), September 2026.
- **Documented:** AMD UG900 *Vivado Design Suite User Guide: Logic Simulation*, Appendix B (SystemVerilog support) and Appendix E (DPI); Altera's Questa–Altera FPGA Edition product page and community forum.

Part of the [Hardware](https://github.com/BrendanJamesLynskey/Hardware) collection.

## Tech

A single self-contained `index.html` — no build step. Fonts from Google Fonts; the support matrix and the simulator picker are plain JavaScript.
