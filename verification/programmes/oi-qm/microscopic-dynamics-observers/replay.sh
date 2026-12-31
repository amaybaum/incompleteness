#!/usr/bin/env bash
# Standalone #2096 research checks. No network, git, lake project or downloads.
set -euo pipefail
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE PYTHONPATH
python3 --version
lean --version
for script in A/checks.py B/check.py C/check.py C/reachable.py C/support.py D/check.py D/ternary.py D/records.py D/controls.py E/CHECK.py aperture_check.py beams_check.py binding_check.py controls.py modules.py wave_controls.py joint_check.py joint_independent.py joint_padded.py joint_pair.py meter_controls.py
do
  echo "Running $script"
  (cd "$(dirname "$script")"; python3 -B "$(basename "$script")")
done
for mod in Slab Kinetic WaveRigidity Signal
do
  echo "Checking $mod"
  report=$(lean -j1 -M2700 -DwarningAsError=true "$mod.lean")
  printf '%s\n' "$report"
  diff -u <(grep "^'$mod\." AXIOMS.txt) <(printf '%s\n' "$report")
done
echo 'Scoped checks and axiom comparisons complete.'
