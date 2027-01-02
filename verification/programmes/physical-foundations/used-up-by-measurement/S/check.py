"""Reproduces every number of REPORT.md. Usage: python3 check.py DA2_FOLDER LEAN PART   (PART = a: count of the first family, about 2 min; b: the rest, about 1 min)
DA2_FOLDER = depth/DA2 of #2150 (for law.py); LEAN = core Lean 4; Mathlib file NPairs.lean is checked separately."""
import subprocess,sys,os
here=os.path.dirname(os.path.abspath(__file__)); os.chdir(here)
def r(*a): 
    p=subprocess.run(a,capture_output=True,text=True); return p.stdout+p.stderr
ok=True
def need(name,out,*texts):
    global ok
    for t in texts:
        good=t in out; ok&=good; print('ok ' if good else 'BAD',name,'|',t)
for n in ('fam','fam4','nonlin','lin3'): r('gcc','-O2','-o',n,n+'.c')
if sys.argv[3]=='a':
    exp={'00':'12          696          932','01':'12          704          852','10':'8          936          281','11':'8          936          281'}
    for k,t in exp.items():
        need('family, case '+k,r('./fam',k[0],k[1],'surv_%s.txt'%k),'survivor up to 3 carriers                           0           '+t if t[:2]=='12' else 'survivor up to 3 carriers                           0            '+t)
        need('four carriers, case '+k,r('./fam4',k[0],k[1],'surv_%s.txt'%k),'fallen 0','4:0;')
else:
    need('s1',r('python3','s1.py'),'2 carriers: readable single functionals 9 = those with Q=0: True','y1 alone readable: False ; y1+y2 readable: True','C1>2 H1 C1>2 , then read q of carrier 2',
     'pairing-preserving gates 720 , mixing a into b 684 , not seen by one direct reading 108 , of these seen when compared with "gate not done" 108')
    need('second family',r('./nonlin'),'laws 1327104: open 1327104','survivors 0, undecided 0','2:1327072 3:32')
    need('third family',r('./lin3'),'laws 5160960','survivors 0 undecided 0')
    need('world Z',r('python3','zworld.py'),'S with twisted links 4 , with untwisted links 2','compared: 179910 , different laws of B\'s complete results: 0','lab states 1501 0','14845 4218')
    need('L*',r('python3','lstar.py',sys.argv[1]),'x=3 9/4  x=4 3  x=2 2','act 1212 , different 0')
    need('dependent pairs',r('python3','dep.py'),'exists: True','S of each pair = 3')
    for f,names in (('Silent.lean',['S_le_p','two_pairs','message_certain','copying_shows_s','both_answers','undo_bound','order_needed','twins']),('World.lean',['one_bit','silent'])):
        o=r(sys.argv[2],f); need(f,o,*[n+"'" for n in names]); bad='error' in o or 'sorry' in o; ok&=not bad; print('ok ' if not bad else 'BAD',f,'no error, no sorry')
print('all as expected' if ok else 'NOT as expected')
