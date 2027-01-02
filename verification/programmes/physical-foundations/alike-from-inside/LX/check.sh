#!/bin/sh
# LX: compiles the frozen copies in snap2/ unchanged, then lists the axioms of EVERY theorem in each compiled file
# (also of those whose author prints none), then my own weakened and dropped versions.
# lean.sh: core Lean. mlean.sh: Lean with Mathlib. Both keep the CPU account.
cd "$(dirname "$0")" || exit 1
E=$(cd .. && pwd); O=$PWD/work/o; [ -n "$1" ] || rm -rf "$O"; mkdir -p "$O/m"
echo "== scan: words that could hide something"
grep -nE 'sorry|native_decide|^ *axiom|unsafe|implemented_by|extern|skipKernel|debug\.' snap2/*/*.lean Mut.lean MutM.lean MutD.lean MutK.lean || echo "none"
echo "== files audited (SHA-256)"; (cd snap2 && sha256sum */*.lean)
one() { # core|math  WHO  file  [more library folders]
  w=$2; f=$3; d=$O/$w; mkdir -p "$d"; p=$d; [ -n "$4" ] && p=$d:$4
  if [ "$1" = core ]; then run() { LEAN_PATH=$p "$E/lean.sh" LX "$@"; }; else run() { EXTRA_LEAN_PATH=$p "$E/mlean.sh" LX "$@"; }; fi
  src=$PWD/snap2/$w/$f.lean; [ "$w" = own ] && src=$PWD/$f.lean
  run -o "$d/$f.olean" "$src" > "$d/$f.txt" 2>&1; s=$?
  e=$(grep -c 'error[:(]' "$d/$f.txt"); n=$(grep -c 'sorryAx' "$d/$f.txt")
  sed "s/MODULE/$f/g" axioms.lean > "$d/ax_$f.lean"
  run "$d/ax_$f.lean" > "$d/$f.ax" 2>&1
  echo "-- $w/$f ($1): exit $s, errors $e, sorryAx $n; $(grep '^TOTAL' "$d/$f.ax" || echo 'no axiom list')"
  grep '^THM' "$d/$f.ax" | sed 's/^THM/  /'; grep -E 'NOT STANDARD|error[:(]' "$d/$f.ax" "$d/$f.txt" | sed "s|$PWD/||g" | head -5
}
if [ -n "$1" ]; then eval "$1"; exit; fi   # one part only: check.sh "one math NR Age"
echo "== core Lean"
one core SX SX; one core SX PP; one math SX AgeAll
one core A1 Merge; one core A2 Small
for f in Helper Product; do one core C1 $f; done
LEAN_PATH=$O/C1 "$E/lean.sh" LX -o "$O/C1/Three.olean" work/lib/Three.lean > /dev/null 2>&1   # last round's file, needed by two of C1's
for f in Alike Chain; do one core C1 $f; done
for f in Closed Far Own P; do one core C2 $f; done
one core CX Own2; one core CX Weak "$O/C1"
one core JT Loss; one core BX Locks
for f in Lossless Product Switch; do cp lib/$f.olean "$O/"; done
one core own Mut "$O"
one core SW Switch3; one core B3 Switch
echo "== Lean with Mathlib"
for f in Alike Contacts Devices; do one math A1 $f; done
for f in Triangle Closed Copies; do one math A2 $f; done
for f in Distance Joint; do one math AX $f; done; one math AX Exchange
for f in Pairs Undo; do one math B1 $f; done
one math B2 First
for f in BX Bell; do one math BX $f; done
one math NR Own; one math NR Age; one math KR Parts; one core KR Cut; one math JT Mirror
mkdir -p "$O/m"; cp "$O"/A1/Alike.olean "$O"/A1/Contacts.olean "$O"/A1/Devices.olean "$O"/A2/Closed.olean "$O"/B1/Pairs.olean "$O"/KR/Parts.olean "$O/m/"
one math own MutM "$O/m"; one math own MutD; one math own MutK "$O/m"
