// Exhaustive search of one-index backgrounds X_t(r)=f(a.r+b t mod N), values 0..m-1.
// q=0: integer solutions (then valid for every q>max needed); q>0: solutions of the rule mod q incl. wraps.
// For each exact solution: residue balance; phase-averaged single-cell (+1 on both slices) response.
// output: N a b f | hit+ hit- | T-values: Q(t) Mxx Myy Mzz ratio to wave | cells, sumsq, maxabs at T
#include <cstdio>
#include <cstdlib>
#include <cmath>
#include <vector>
#include <cstring>
#include <algorithm>
using namespace std;
static inline int R3(int m){m+=1;return m>=0?m/3:-((-m+2)/3);}
const int T=20,W=2*T+3;static int A[W*W*W],B[W*W*W];
int main(int n,char**v){int N=atoi(v[1]),m=atoi(v[2]),q=atoi(v[3]);double tol=atof(v[4]);int Tm=n>5?atoi(v[5]):T;
 vector<int>f(N,0);long found=0,bal=0;
 long tot=1;for(int i=0;i<N;i++)tot*=m;
 int h=N/2;
 for(long code=0;code<tot;code++){long c=code;for(int i=0;i<N;i++){f[i]=c%m;c/=m;}
  if(!q&&*min_element(f.begin(),f.end())!=0)continue;
  bool least=true;for(int s=1;s<N&&least;s++)for(int i=0;i<N;i++){int d=f[(i+s)%N]-f[i];if(d<0){least=false;break;}if(d>0)break;} if(!least)continue;
  bool prim=true;for(int s=1;s<N;s++)if(N%s==0){bool e=true;for(int i=0;i<N;i++)if(f[i]!=f[(i+s)%N])e=false;if(e)prim=false;}if(!prim)continue;
  vector<vector<int>>g(h+1,vector<int>(N));for(int a=0;a<=h;a++)for(int i=0;i<N;i++)g[a][i]=f[(i+a)%N]+f[(i-a+N)%N];
  for(int a=0;a<=h;a++)for(int b=a;b<=h;b++)for(int c2=max(b,1);c2<=h;c2++){
   int S[64],p=0,mi=0,z=0;for(int i=0;i<N;i++){S[i]=g[a][i]+g[b][i]+g[c2][i];int r=((S[i]%3)+3)%3;p+=r==1;mi+=r==2;}
   if(fabs(p/(double)N-1./3)>tol||fabs(mi/(double)N-1./3)>tol)continue;
   for(int w=0;w<=h;w++){bool ok=true;for(int i=0;i<N&&ok;i++){int e=R3(S[i])-g[w][i];if(q)e%=q;ok=e==0;}
    if(!ok)continue;found++;
    int G=N;{int x=a;while(x){int y=G%x;G=x;x=y;}x=b;while(x){int y=G%x;G=x;x=y;}x=c2;while(x){int y=G%x;G=x;x=y;}} 
    // average over all phases (time phases are included when gcd(a)=1)
    vector<double>Q(Tm+1,0),Mx(Tm+1,0),My(Tm+1,0),Mz(Tm+1,0);double cells=0,sq=0;int mx=0;
    for(int ph=0;ph<N;ph++){memset(A,0,sizeof A);memset(B,0,sizeof B);int*P=A,*O=B;auto I=[&](int x,int y,int z){return((x+T+1)*W+y+T+1)*W+z+T+1;};P[I(0,0,0)]=1;O[I(0,0,0)]=1;
     for(int t=0;t<=Tm;t++){double s=0,s1=0,s2=0,s3=0;
       for(int x=-t;x<=t;x++)for(int y=-t+abs(x);y<=t-abs(x);y++)for(int zz=-t+abs(x)+abs(y);zz<=t-abs(x)-abs(y);zz++){int d=P[I(x,y,zz)];if(d){s+=d;s1+=d*x*x;s2+=d*y*y;s3+=d*zz*zz;if(t==Tm){cells++;sq+=d*d;mx=max(mx,abs(d));}}}
       Q[t]+=s/N;Mx[t]+=s1/N;My[t]+=s2/N;Mz[t]+=s3/N; if(t==Tm)break;
       int u=t+1;for(int x=-u;x<=u;x++)for(int y=-u+abs(x);y<=u-abs(x);y++)for(int zz=-u+abs(x)+abs(y);zz<=u-abs(x)-abs(y);zz++){int i=I(x,y,zz);int sd=P[i+1]+P[i-1]+P[i+W]+P[i-W]+P[i+W*W]+P[i-W*W];
        if(sd==0){O[i]=-O[i];if(!q||O[i]==0)continue;}
        else { int s0=S[(((a*x+b*y+c2*zz+w*t+ph)%N)+N)%N]; O[i]=R3(s0+sd)-R3(s0)-O[i]; }
        if(q){int bv=f[(((a*x+b*y+c2*zz+w*(t+1)+ph)%N)+N)%N];int nv=((bv+O[i])%q+q)%q;O[i]=nv-bv;}}
       swap(P,O);}}
    double e=0,e2=0;for(int t=1;t<=Tm;t++){e+=(Q[t]-1)*(Q[t]-1);double w0=(t*t+t)/3.;e2+=(pow(Mx[t]/w0-1,2)+pow(My[t]/w0-1,2)+pow(Mz[t]/w0-1,2))/3;}
    printf("%.4f %.4f %.1f %.1f %d N%d a%d,%d,%d b%d f=",sqrt(e/Tm),sqrt(e2/Tm),cells/N,sq/N,mx,N,a,b,c2,w);for(int i=0;i<N;i++)printf("%d%s",f[i],i<N-1?".":"");
    printf(" h%d,%d g%d Q",p,mi,G);for(int t=0;t<=Tm;t+=4)printf(" %.2f",Q[t]);printf(" M %.2f %.2f %.2f\n",Mx[Tm]/((Tm*Tm+Tm)/3.),My[Tm]/((Tm*Tm+Tm)/3.),Mz[Tm]/((Tm*Tm+Tm)/3.));fflush(stdout);
   }}}
 fprintf(stderr,"N=%d m=%d q=%d tol=%g : %ld balanced exact solutions\n",N,m,q,tol,found);
}
