#!/bin/sh
# CTRL-COH-3 (#865) hard CPU cap for the completion run (owner decision, #914 comment 7494279551:
# one additional CPU-hour, total and final). Usage: budget_run.sh LEDGER CAP_SECONDS CMD [ARGS...]
# LEDGER accumulates the CPU seconds (user + system) of every command run through this script;
# each command runs under `ulimit -t` set to the remainder of CAP_SECONDS, under nice and a 4 GB
# address-space cap (plan section 8). A command killed at the cap ends the run: exit status 99.
ledger=$1; cap=$2; shift 2
touch "$ledger"
used=$(awk '{s += $1} END {printf "%d", s + 0.999}' "$ledger")
left=$((cap - used))
if [ "$left" -le 0 ]; then echo "budget exhausted: $used of $cap s"; exit 99; fi
tf=$(mktemp)
( ulimit -v 4194304; ulimit -t "$left"; exec /usr/bin/time -f "%U %S" -o "$tf" nice -n 10 "$@" )
rc=$?
awk '{printf "%.2f\n", $1 + $2}' "$tf" | tail -1 >> "$ledger"
rm -f "$tf"
used=$(awk '{s += $1} END {printf "%.1f", s}' "$ledger")
echo "cpu used so far: $used of $cap s (exit $rc)"
case $rc in 137|152) exit 99;; esac
exit $rc
