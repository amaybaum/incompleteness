# linked voters: about 40 s; needs numpy and g++. Ends "all as expected".
import os,re,subprocess
from concurrent.futures import ThreadPoolExecutor
os.chdir(os.path.dirname(os.path.abspath(__file__)))
import conf, why
bad=[]
def ck(n,ok,*i): print('ok  ' if ok else 'BAD ',n,*i,flush=True);bad.extend([] if ok else [n])
subprocess.check_call('g++ -O3 -march=native -o link link.cpp',shell=True)
def go(d): return subprocess.run(['./link',str(d),str(d),'2','5000'],capture_output=True,text=True).stdout
with ThreadPoolExecutor(3) as p: o=dict(zip((3,16,24),p.map(go,(3,16,24))))
def get(d): return [int(re.search(k+r' (\d+)',o[d]).group(1)) for k in('undisturbed right','runs','first vote wrong','clean signal','EXTRA by linking')]
ck('spacing 16 and 24: undisturbed right; 118592 runs; first vote wrong 12568; second wrong with a clean input 7492; extra failures through linking 1015',get(16)==get(24)==[1,118592,12568,7492,1015],get(16),get(24))
ck('spacing 3: undisturbed right, extra failures too',get(3)[0]==1 and get(3)[4]>1000,get(3))
E=[[int(v) for v in l.split('<')[0].split()] for l in o[24].split('\n') if '<-' in l]
ck('second program (plain numpy) confirms six of them at spacing 12 (first right, linked wrong, clean input right), and all right without the error',
   all(conf.test(12,v[0],v[1],[tuple(v[2:6])])==(True,False,True) and conf.test(12,v[0],v[1],[])==(True,)*3 for v in E[::97]),len(E[::97]))
ck('in each of 24 sampled cases an extra signal travels beside or behind the message at the same speed',all(why.companions(v[0],v[2:6]) for v in E[::25]),len(E[::25]))
print('all as expected' if not bad else 'NOT AS EXPECTED: %s'%bad)
