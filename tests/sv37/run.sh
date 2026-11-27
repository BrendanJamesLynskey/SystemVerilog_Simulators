#!/bin/bash
# Re-runs the eight synthesis-subset constructs (c1..c8) through every tool.
# Usage: tests/sv37/run.sh [outdir]      Writes one log per tool and case, plus summary.txt.
# Tools are looked up at the paths below; edit them for another machine.
# Vivado synthesis is optional: set RUN_VIVADO=1 and run the script under a memory cap, e.g.
#   systemd-run --user --scope -p MemoryMax=2G nice -n 15 env RUN_VIVADO=1 tests/sv37/run.sh
here=$(cd "$(dirname "$0")" && pwd)
out=${1:-$here/results}
mkdir -p "$out"; cd "$here"
OSS=$HOME/.local/opt/oss-cad-suite/bin
V5020=$HOME/.local/opt/verilator-deb/root/usr/share/verilator
V5048=$HOME/.local/opt/verilator-5048/root/usr/share/verilator
PYS=$HOME/.local/opt/verif-venv/bin/python
VIV=/opt/Xilinx/2025.2/Vivado/bin
cases="c1_return c2_import c3_structlit c4_callselect c5_inside c6_negcast c7_packed2d c8_varpartsel"
: > "$out/summary.txt"
rec() { # tool case status
  printf '%-22s %-16s %s\n' "$1" "$2" "$3" >> "$out/summary.txt"; }
run() { # tool case cmd...  (log to file, status = ok / FAIL; xsim tools exit 0 on errors, so also grep ERROR)
  local tool=$1 c=$2; shift 2
  "$@" > "$out/$tool.$c.log" 2>&1; local rc=$?
  grep -q '^ERROR:' "$out/$tool.$c.log" && rc=1
  rec "$tool" "$c" "$([ $rc -eq 0 ] && echo ok || echo FAIL)"
}
{ echo "date: $(date -u +%FT%TZ)"
  "$OSS/yosys" -V; "$OSS/slang" --version | head -1; iverilog -V 2>&1 | head -1
  for r in "$V5020" "$V5048"; do VERILATOR_ROOT=$r "$r/bin/verilator" --version; done
  "$OSS/verilator" --version
  "$PYS" -c "import pyslang;print('pyslang',pyslang.__version__)"
  [ -x "$VIV/xvlog" ] && "$VIV/vivado" -version 2>&1 | head -1; } > "$out/versions.txt" 2>&1
for c in $cases; do
  run iverilog        $c iverilog -g2012 -o /dev/null pkg.sv $c.sv
  for v in 5020 5048; do
    r=V$v; root=${!r}
    run verilator-$v  $c env VERILATOR_ROOT=$root $root/bin/verilator --lint-only -Wno-fatal --top-module t pkg.sv $c.sv
  done
  run verilator-5055  $c $OSS/verilator --lint-only -Wno-fatal --top-module t pkg.sv $c.sv
  run yosys-native    $c $OSS/yosys -q -p "read_verilog -sv pkg.sv $c.sv; hierarchy -check -top t; synth -top t; stat; write_verilog -noattr $out/yosys-native.$c.v"
  run yosys-slang     $c $OSS/yosys -q -m slang -p "read_slang pkg.sv $c.sv --top t; synth -top t; stat; write_verilog -noattr $out/yosys-slang.$c.v"
  # Functional check of what Yosys produced: simulate its netlist (Icarus) against an expected function.
  for y in yosys-native yosys-slang; do
    if [ -s "$out/$y.$c.v" ]; then
      iverilog -g2012 -o "$out/$y.$c.vvp" "$out/$y.$c.v" tb_$c.sv > "$out/$y.func.$c.log" 2>&1 && vvp "$out/$y.$c.vvp" >> "$out/$y.func.$c.log" 2>&1
      rec "$y-netlist-sim" "$c" "$(grep -o 'FUNC .*' "$out/$y.func.$c.log" | head -1)"
    fi
  done
  run pyslang         $c $PYS "$here/pys.py" pkg.sv $c.sv
  if [ -x "$VIV/xvlog" ]; then
    run xsim          $c bash -c "rm -rf xsim.dir; $VIV/xvlog -sv pkg.sv $c.sv && $VIV/xelab t -s s_$c -debug off; rm -rf xsim.dir *.jou *.pb"
  fi
  if [ -n "$RUN_VIVADO" ]; then
    echo "set_param general.maxThreads 1; set_param synth.maxThreads 1; read_verilog -sv pkg.sv $c.sv; synth_design -top t -part xc7a35tcpg236-1 -mode out_of_context; exit" > "$out/viv_$c.tcl"
    run vivado-synth  $c $VIV/vivado -mode batch -nojournal -nolog -source "$out/viv_$c.tcl"
  fi
done
rm -rf xsim.dir; rm -f xvlog.* xelab.* webtalk* *.jou *.pb
cat "$out/summary.txt"
