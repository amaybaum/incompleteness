// Search for contents of an n-box that keep the centre's history longest.  Raw rule, full 3-D, one half-world, cone of radius T so no walls.
// Outside battery: per octant-of-directions biased random, constants, stripes, plane waves f(t+v.r), stacks of plane waves in slabs of thickness 2..4.
// pen(x) = first tick at which two outsides of the battery give different values at the centre.  An upper bound for the true penetration tick of x.
#include <cstdio>
#include <ctime>
#include <cstdlib>
#include <cstdint>
#include <vector>
#include <random>
#include <cstring>
#include <algorithm>
using namespace std; typedef uint64_t u; static int T; const int M=44,W=2*M+1; static u X[W][W][W],Y0[W][W][W]; static mt19937_64 g;
static int n,lo_,hi_; static vector<int> cx,cy,cz;
struct Bat{vector<vector<u>> w;}; // values listed in cone order
template<class F>static void cone(F f){for(int x=-T-1;x<=T+1;x++)for(int y=-(T+1-abs(x));y<=T+1-abs(x);y++){int q=T+1-abs(x)-abs(y);for(int z=-q;z<=q;z++)f(x,y,z);}}
static inline bool inb(int x,int y,int z){return x>=lo_&&x<=hi_&&y>=lo_&&y<=hi_&&z>=lo_&&z<=hi_;}
static vector<u> mk(){ // 64 outsides
 vector<u> v;int kd[64],V[64],ax[64];double p[64];static bool fz[64][200][200];static int sl[64][400];int st[64];static uint32_t oc[64];
 for(int k=0;k<64;k++){kd[k]=g()%8;V[k]=g()%8;ax[k]=g()%3;p[k]=(1+g()%9)/10.;st[k]=g();oc[k]=g();int c=0,left=0;for(int i=0;i<400;i++){if(!left){c++;left=2+g()%3;}sl[k][i]=c%200;left--;}
   for(int a=0;a<200;a++)for(int b=0;b<200;b++)fz[k][a][b]=(g()%1000)<p[k]*1000;}
 cone([&](int x,int y,int z){u r=0;int s=(x+y+z)&1;for(int k=0;k<64;k++){int b;int c=s+((V[k]&1)?-x:x)+((V[k]&2)?-y:y)+((V[k]&4)?-z:z);
   switch(kd[k]){case 0:b=fz[k][0][c+100];break;case 1:case 2:{int q=ax[k]==0?x:ax[k]==1?y:z;b=fz[k][sl[k][q+200]][c+100];}break;
    case 3:b=oc[k]>>((x>0)+2*(y>0)+4*(z>0))&1;break;case 4:b=((ax[k]?x:z)+y+st[k])&1;break;default:b=(g()%1000)<p[k]*1000;}
   r|=(u)b<<k;}v.push_back(r);});return v;}
static int run(const vector<u>&P,const vector<char>&c,u*ref,int cap,u*diff){ // returns first tick with difference (within word or against ref), fills ref
 size_t i=0;cone([&](int x,int y,int z){X[x+M][y+M][z+M]=inb(x,y,z)?(c[((x-lo_)*n+y-lo_)*n+z-lo_]?~0ull:0):P[i];i++;});
 for(int t=1+((0));t<cap;t++){int nt=t+1;int r=T+1-nt;if(r<0)break;for(int x=-r;x<=r;x++)for(int y=-(r-abs(x));y<=r-abs(x);y++){int q=r-abs(x)-abs(y);int z0=-q;if((z0+x+y+nt)&1)z0++;for(int z=z0;z<=q;z+=2){
   u*p=&X[x+M][y+M][z+M];u a=0,b=0,h=0;u e[6]={p[W*W],p[-W*W],p[W],p[-W],p[1],p[-1]};for(u v:e){u c1=a&v;a^=v;u c2=b&c1;b^=c1;h^=c2;}*p^=(b&~h)|(h&~b&~a);}}
  if(nt%2==0){u v=X[M][M][M];if(ref[nt]>1)ref[nt]=v&1;u d=v^(ref[nt]?~0ull:0);if(d){*diff=d;return nt;}}}
 return cap+1;}
static vector<vector<u>> B;
static double score(const vector<char>&c,int nb,int&pt){u ref[128];for(u&r:ref)r=2;int cap=T;double cnt=0;pt=T+1;for(int k=0;k<nb;k++){u d=0;int t=run(B[k],c,ref,cap,&d);if(t<pt){pt=t;cap=t;cnt=__builtin_popcountll(d);}else if(t==pt&&t<=T)cnt+=__builtin_popcountll(d);}
 return pt-cnt/(64.*nb+1);} // later refs may shift counts slightly; only a search guide
int main(int ac,char**av){n=atoi(av[1]);T=atoi(av[2]);double secs=atof(av[3]);g.seed(atoi(av[4]));int nb=ac>5?atoi(av[5]):3,NB=ac>6?atoi(av[6]):60;lo_=-(n/2);hi_=lo_+n-1;
 for(int i=0;i<NB;i++)B.push_back(mk());clock_t t0=clock();vector<char> best;int bp=0;long ev=0;int N=n*n*n;int pt;
 {vector<char> z(N,0);score(z,NB,pt);printf("n %d zeros: %d;",n,pt);vector<char> s(N);for(int x=0;x<n;x++)for(int y=0;y<n;y++)for(int w=0;w<n;w++)s[(x*n+y)*n+w]=(x+y)&1;score(s,NB,pt);printf(" stripes: %d\n",pt);
  int h[128]={0};for(int i=0;i<200;i++){vector<char> r(N);for(auto&b:r)b=g()&1;score(r,NB,pt);h[pt]++;}printf(" random contents, full battery:");for(int i=0;i<=T+1;i++)if(h[i])printf(" %d:%d",i,h[i]);puts("");fflush(stdout);}
 while((clock()-t0)/(double)CLOCKS_PER_SEC<secs){vector<char> c(N);int m=g()%4;for(int i=0;i<N;i++)c[i]=m==0?0:m==1?((i/n/n+i/n%n)&1):g()&1;
  double s=score(c,nb,pt);int fail=0;while(fail<400&&(clock()-t0)/(double)CLOCKS_PER_SEC<secs){auto d=c;int k=1+g()%3;while(k--)d[g()%N]^=1;double q=score(d,nb,pt);ev++;if(q>=s){if(q>s)fail=0;s=q;c=d;}fail++;}
  score(c,NB,pt);if(pt>bp){bp=pt;best=c;printf(" best %d (%ld evals): ",pt,ev);for(char b:c)putchar('0'+b);puts("");fflush(stdout);}}
 printf("n %d T %d hardest found: penetrated at tick %d%s, %ld evals\n",n,T,bp,bp>T?" (NOT penetrated)":"",ev);}
