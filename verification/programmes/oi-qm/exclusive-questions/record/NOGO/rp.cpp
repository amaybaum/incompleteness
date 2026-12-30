// ring law with state-dependent right link (law 1) and additive ring (law 0); record = site 0, x now, p before
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <vector>
#include <string>
using namespace std; typedef unsigned long long U;
int L,q,law; 
struct St{int a[12],b[12];}; // now, before
void step(St&s){int n[12];for(int i=0;i<L;i++){int l=s.a[(i+L-1)%L],r=s.a[(i+1)%L];if(law&&r==0)r=s.a[(i+2)%L];n[i]=(l+r-s.b[i]+q)%q;}for(int i=0;i<L;i++){s.b[i]=s.a[i];s.a[i]=n[i];}}
vector<int> stamp,val;int cur=0;
// does region R fix the label (0:x,1:p,2:both) over the listed states?
bool fixes(const vector<St>&v,int N,int R,int w){cur++;for(int k=0;k<N;k++){int key=0;for(int i=0;i<L;i++)if(R>>i&1)key=key*q*q+v[k].a[i]*q+v[k].b[i];
  int r=k%(q*q),l=w==0?r/q:w==1?r%q:r;if(stamp[key]!=cur){stamp[key]=cur;val[key]=l;}else if(val[key]!=l)return false;}return true;}
int fact(const vector<St>&v,int N,int w){int F=(1<<L)-1;for(int R=1;R<(1<<(L-1));R++){ if(__builtin_popcount(R)>L-1)continue; if(fixes(v,N,R,w)&&fixes(v,N,F^R,w))return R;}return 0;}
int main(int c,char**V){int mode=atoi(V[1]);law=atoi(V[2]);q=atoi(V[3]);L=atoi(V[4]);int Tm=atoi(V[5]);
 int S=1;for(int i=0;i<L;i++)S*=q*q;stamp.assign(S,0);val.assign(S,0);
 int n=L-1;long tot=1;int opt=mode==1?q*q:2*q;for(int i=0;i<n;i++)tot*=opt;
 int N=q*q;if(mode==2)for(int i=0;i<n;i++)N*=q; vector<St>v(N);
 long cnt[3]={0,0,0};int first[3]={99,99,99};string ex[3];long xp=0;
 for(long z=0;z<tot;z++){int o[12];long t=z;for(int i=1;i<L;i++){o[i]=t%opt;t/=opt;}
  for(int k=0;k<N;k++){int r=k%(q*q),f=k/(q*q);v[k].a[0]=r/q;v[k].b[0]=r%q;for(int i=1;i<L;i++){if(mode==1){v[k].a[i]=o[i]/q;v[k].b[i]=o[i]%q;}else{int u=f%q;f/=q;if(o[i]<q){v[k].a[i]=o[i];v[k].b[i]=u;}else{v[k].a[i]=u;v[k].b[i]=o[i]-q;}}}}
  bool h[3]={0,0,0};
  for(int T=1;T<=Tm;T++){for(int k=0;k<N;k++)step(v[k]);
   int f[3];for(int w=0;w<3;w++){ if(w<2){f[w]=1;continue;} if(w==2&&(!f[0]||!f[1])){f[2]=0;continue;} f[w]=(h[w]&&w<2&&h[2])?1:fact(v,N,w);
    if(f[w]){ if(!h[w]){h[w]=1;cnt[w]++;} if(T<first[w]){first[w]=T;char B[200];int m=0;for(int i=1;i<L;i++)m+=mode==1?sprintf(B+m,"%d%d ",o[i]/q,o[i]%q):sprintf(B+m,"%s%d ",o[i]<q?"now":"bef",o[i]%q);sprintf(B+m,"region mask %d",f[w]);ex[w]=B;}}}
   if(h[2])break;}
  if(h[0]&&h[1])xp++;
 }
 printf("%s law %d q %d L %d T<=%d starts %ld: x fact %ld, p fact %ld, pair %ld | first T %d %d %d | pair example: %s\n",mode==1?"point":"one-digit",law,q,L,Tm,tot,cnt[0],cnt[1],cnt[2],first[0],first[1],first[2],ex[2].c_str());
}
