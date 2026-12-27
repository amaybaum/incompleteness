#!/bin/sh
# Final-H re-check of the #1468 regression audit (REPORT §8), one command.
#   sh recheck.sh H PLAN_DIR PREV_EDITS AUDIT_DIR OUT_DIR
# H          the final H (full SHA, on main)
# PLAN_DIR   the amended plan's a1exit-deletion-20261121/ at the final plan head (edits.json, edits_check.py)
# PREV_EDITS edits.json at 4c79be642ca631573f06b444903be75ec4f5e2b6 (blob ec384fdf...)
# AUDIT_DIR  a1exit-regression-20261127/ at this commit or later (delta.py with --json), inside a checkout
#            whose object store holds H (baseline.py is read from ../a1exit-regression-20261121/)
# OUT_DIR    an empty directory for the results
# Exit status: that of evaluate.py (0 CLEAN, 1 READ, 2 BLOCKED, 3 ERROR); 3 if an argument is missing or a
# step fails.
set -u
[ "$#" -eq 5 ] || { echo 'usage: sh recheck.sh H PLAN_DIR PREV_EDITS AUDIT_DIR OUT_DIR' >&2; exit 3; }
H=$1; PLAN=$2; PREV=$3; AUD=$4; OUT=$5; HERE=$(cd "$(dirname "$0")" && pwd)
D0=d7794dc9e43a0c66328747354787a707ed2dae88   # main at the audit's drafting (REPORT §1)
mkdir -p "$OUT" && rm -f "$OUT/recheck.json" || exit 3
git -C "$AUD" diff --stat "$D0" "$H" -- ':/papers/*.md' ':/book/*.md' > "$OUT/drift-stat.txt" || exit 3
python3 -I -B "$HERE/drift.py" "$AUD" "$D0" "$H" "$OUT/drift.json" > "$OUT/drift.out" || exit 3
python3 -I -B "$AUD/delta.py" --rev "$H" --plan-dir "$PLAN" --prev-edits "$PREV" --json "$OUT/delta.json" \
  > "$OUT/delta.out" || exit 3
python3 -I -B "$HERE/evaluate.py" "$OUT/delta.json" "$OUT/drift.json" "$OUT/recheck.json"
