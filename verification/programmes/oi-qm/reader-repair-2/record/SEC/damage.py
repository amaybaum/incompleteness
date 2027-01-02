# damaged proofs must be refused
import subprocess,random,os,sys
w=os.path.dirname(os.path.abspath(__file__)); c,p=[f"{w}/w/{sys.argv[1]}.{e}" for e in('cnf','lrat')]
run=lambda c,p:subprocess.run([w+'/lrat',c,p],capture_output=True,text=True).stdout.strip()
print('intact:',run(c,p)); L=open(p).read().split('\n'); A=[i for i,l in enumerate(L) if l and ' d ' not in l]
def t(n,M,cnf=c):
    open(w+'/w/dmg','w').write('\n'.join(M)); print(n+':',run(cnf,w+'/w/dmg'))
i=A[-1]; q=L[i].split(); z=q.index('0')
t('last line removed',L[:i]+L[i+1:])
t('last hint of final step removed',L[:i]+[' '.join(q[:-2]+['0'])]+L[i+1:])
t('hint made negative',L[:i]+[' '.join(q[:z+1]+['-'+q[z+1]]+q[z+2:])]+L[i+1:])
for i in A[:-1]:
    q=L[i].split()
    if q.index('0')>2: break
t('literal removed from a step',L[:i]+[' '.join(q[:1]+q[2:])]+L[i+1:])
q2=q[:]; q2[1]=str(-int(q[1])); t('literal sign changed',L[:i]+[' '.join(q2)]+L[i+1:])
t('step removed',L[:A[0]]+L[A[0]+1:])
C=open(c).read().split('\n'); used={h for j in A for h in L[j].split()[L[j].split().index('0')+1:]}
k=min(int(h) for h in used if 0<int(h)<len(C)-1); C[k]='1 -1 0'; open(w+'/w/dmgc','w').write('\n'.join(C)); t('used clause of the question replaced',L,w+'/w/dmgc')
