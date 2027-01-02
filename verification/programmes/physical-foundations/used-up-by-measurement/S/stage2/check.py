"""Usage: python3 check.py CORE_LEAN   (about 10 s). Export.lean needs Mathlib and is run separately; its output is appended to check.log."""
import subprocess,sys,os
os.chdir(os.path.dirname(os.path.abspath(__file__))); r=lambda *a:(lambda p:p.stdout+p.stderr)(subprocess.run(a,capture_output=True,text=True))
o=r('python3','stage2.py'); ok=True
for t in ("A1 one-to-one on 64 states: True ; with empties coming in it is K of world Z: True","setting for certain: True","merged pairs 23592 , never caught 0 , stations needed at most |E|-1: True","never depends on it: True",
 "one-to-one : cases 48696 , p lost from both carriers 0","cases 50200 , p lost from both carriers 2873","S of the first pair = 4.0","results 71025 , different 0","[{(0, 0): 1, (1, 1): 1}, {(0, 1): 1, (1, 0): 1}]"):
    g=t in o; ok&=g; print('ok ' if g else 'BAD',t)
l=r(sys.argv[1],'World2.lean'); g="'Z2.one_bit' depends on axioms: [propext, Quot.sound]" in l and 'error' not in l and 'sorry' not in l; ok&=g; print('ok ' if g else 'BAD','World2.lean')
print('all as expected' if ok else 'NOT as expected')
