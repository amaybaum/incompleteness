"""Reproduces every number of the opponent's report. Usage: python3 check.py DA2_FOLDER S_FOLDER LEAN PART
DA2_FOLDER = depth/DA2 of #2150, S_FOLDER = line S (for surv_*.txt and zworld.py), LEAN = core Lean 4, PART a (fast) or b (zplus.py, about 45 s)"""
import subprocess,sys
def r(*a): p=subprocess.run(a,capture_output=True,text=True); return p.stdout+p.stderr
ok=True
def need(n,out,*ts):
    global ok
    for t in ts: g=t in out; ok&=g; print('ok ' if g else 'BAD',n,'|',t)
D,S,L,part=sys.argv[1:5]; py=sys.executable
if part=='a':
    o=r(py,'lreuse.py',D); need('L* without its flag',o,'again: False | largest difference of B\'s lists with/without A\'s contact: 3/4','again: True | largest difference of B\'s lists with/without A\'s contact: 0')
    need('survivors = one-bit laws',r(py,'cover.py',S+'/surv_10.txt',S+'/surv_11.txt'),'surv_10.txt survivors 1225 obey Ok 1225 ; laws that obey Ok but are no survivors 0','surv_11.txt survivors 1225 obey Ok 1225 ; laws that obey Ok but are no survivors 0')
    need('792 and 144',r(py,'factor.py',S+'/surv_10.txt'),"('lossy notes', 'one-bit'): 792","('lossy notes', 'not one-bit'): 144")
    r('gcc','-O3','-o','copyblank','copyblank.c'); need('copying onto blanks only',r('./copyblank','0','1'),'laws 23224320 survivors 0 undecided 0'); r('rm','-f','copyblank')
    need('extra',r(py,'extra.py',D,S),'repeatable: True , S = 4.0','shows the sink bit: True','x 3 : difference of B\'s lists 3/4','32768 starts, S 4.0 , all side conditions True')
    need('bound',r(py,'bound.py'),'S = 3 ;','at x=0,1: 1/2 1/2 (the')
    o=r(L,'OneBit.lean'); need('OneBit.lean',o,*["SX.%s'"%n for n in ('one_bit','two_ok','H_ok','K_ok','nand_ok','ask_ok','k_one_to_one','sink_ok','sink_tells')]); b='error' in o or 'sorry' in o; ok&=not b; print('BAD' if b else 'ok ','no error, no sorry')
else:
    need('Z+',r(py,'zplus.py'),'won 128 of 128','differ: 0 of 700','differ 15 of 300','differ 64 of 300')
print('all as expected' if ok else 'NOT as expected')
# stage 3 is checked apart: python3 mqubit.py STAGE3_FOLDER ; Swap.lean with Mathlib
