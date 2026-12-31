#!/usr/bin/env bash
# Reruns every Lean file (Lean 4.33.0, no Mathlib) and every check program below this directory's parent.
# Usage: LEAN=/path/to/lean bash replay/run_all.sh     Needs python3 with sympy and numpy.
cd "$(dirname "$0")/.." || exit 1
L=${LEAN:-lean}; bad=0; n=0
"$L" --version || { echo "Lean not found: set LEAN"; exit 2; }
T=$(mktemp -d)
mkdir "$T/lib"; for m in E2 E4; do "$L" -o "$T/lib/$m.olean" reports/E/$m.lean >/dev/null || echo "$m did not compile"; done   # E3 and E4glue import them
export LEAN_PATH="$T/lib"
while read -r f; do
  n=$((n+1)); d=$(dirname "$f"); b=$(basename "$f")
  if [[ $f == *.lean ]]; then
    out=$( (cd "$d" && timeout 60 "$L" "$b") 2>&1); rc=$?
    [[ $out == *sorryAx* || $out == *"declaration uses"* ]] && rc=99
    ax=$(grep -o "depends on axioms: \[[^]]*\]" <<<"$out" | tr -d '[]' | sed 's/depends on axioms: //' | tr ',' '\n' | tr -d ' ' | sort -u | paste -sd, -)
    note="axioms: ${ax:-not printed or none}"
  else
    cp -r "$d" "$T/w$n"; out=$( (cd "$T/w$n" && timeout 60 python3 "$b") 2>&1); rc=$?
    note=""; grep -qE "^FAIL|Traceback|AssertionError" <<<"$out" && rc=98
  fi
  [ $rc -eq 0 ] && s=ok || { s="rc=$rc"; bad=$((bad+1)); }
  echo "$s  $f  $note"
done < <(find . -name '*.lean' -o -name '*.py' | sort)
rm -rf "$T"
echo "files: $n  not ok: $bad"; exit $((bad>0))
