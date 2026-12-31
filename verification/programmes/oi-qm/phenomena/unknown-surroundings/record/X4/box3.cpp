// All 2^27 contents of a 3x3x3 box (one parity half-world, both slices).  Which keep the history of the centre cell up to tick T whatever the outside is?
// Contents are run 64 at a time against sampled outsides; every outside that changes the centre's history kills the content.  Survivors of T are the candidates for T+2.
// Empty list = finite theorem: every content of the box is penetrated within T ticks (real outside, only its two starting slices chosen).
#include <cstdio>
#include <cstdlib>
#include <cstdint>
#include <vector>
#include <random>
using namespace std; typedef uint64_t u;
const int M=30,W=2*M+1; static u X[W][W][W]; static int num[3][3][3][1];
static mt19937_64 g(5);
struct Out{int kind;u seed;};
static u obit(const Out&o,int s,int x,int y,int z){ if(o.kind==0)return 0;if(o.kind==1)return ~0ull; if(o.kind==2)return ((x+y+z*0+(s>>1)+(int)o.seed)&1)?~0ull:0;
 if(o.kind==3)return (o.seed>>((x>0)+2*(y>0)+4*(z>0)))&1?~0ull:0;
 u h=o.seed^((u)(x+100)*0x9E3779B97F4A7C15ull)^((u)(y+100)*0xC2B2AE3D27D4EB4Full)^((u)(z+100)*0x165667B19E3779F9ull);h^=h>>31;h*=0xBF58476D1CE4E5B9ull;h^=h>>29;h*=0x94D049BB133111EBull;h^=h>>32;
 return (int)(h&7)<(int)(1+(o.seed>>40)%7)?~0ull:0;}
static vector<vector<u>> pre;
static void run(const u*c,int T,const vector<u>&P,u*hist){ // c[27] words
 int k=0;size_t n=0;for(int x=-T-1;x<=T+1;x++)for(int y=-T-1;y<=T+1;y++)for(int z=-T-1;z<=T+1;z++){if(abs(x)+abs(y)+abs(z)>T+1)continue;
   X[x+M][y+M][z+M]=(abs(x)<=1&&abs(y)<=1&&abs(z)<=1)?c[k++]:P[n];n++;}
 for(int t=2;t<=T;t++){int r=T+1-t;for(int x=-r;x<=r;x++)for(int y=-(r-abs(x));y<=r-abs(x);y++){int q=r-abs(x)-abs(y);int z0=-q;if((z0+x+y+t)&1)z0++;for(int z=z0;z<=q;z+=2){
   u*p=&X[x+M][y+M][z+M];u e[6]={p[W*W],p[-W*W],p[W],p[-W],p[1],p[-1]};u a=0,b=0,h=0;for(u v:e){u c1=a&v;a^=v;u c2=b&c1;b^=c1;h^=c2;}*p^=(b&~h)|(h&~b&~a);}}
  if(t%2==0)hist[t/2]=X[M][M][M];}
}
int main(int ac,char**v){int Tmax=atoi(v[1]);vector<uint32_t> S;bool first=true;vector<Out> outs={{0,0},{1,0},{2,0},{2,1}};for(int i:{1,254,24})outs.push_back({3,(u)i});
 for(int T=8;T<=Tmax;T+=2){while(outs.size()<(size_t)(first?14:600))outs.push_back({(int)(g()%8==0?3:4),g()});
  pre.clear();for(auto&o:outs){vector<u> P;for(int x=-T-1;x<=T+1;x++)for(int y=-T-1;y<=T+1;y++)for(int z=-T-1;z<=T+1;z++)if(abs(x)+abs(y)+abs(z)<=T+1)P.push_back(obit(o,(x+y+z)&1,x,y,z));pre.push_back(P);}
  vector<uint32_t> N;size_t n=first?(1u<<27):S.size();
  for(size_t b=0;b<n;b+=64){int m=n-b<64?n-b:64;u c[27]={0};
   if(first){static const u L[6]={0xAAAAAAAAAAAAAAAAull,0xCCCCCCCCCCCCCCCCull,0xF0F0F0F0F0F0F0F0ull,0xFF00FF00FF00FF00ull,0xFFFF0000FFFF0000ull,0xFFFFFFFF00000000ull};for(int i=0;i<6;i++)c[i]=L[i];for(int i=6;i<27;i++)c[i]=(b>>i)&1?~0ull:0;}
   else for(int j=0;j<m;j++)for(int i=0;i<27;i++)if(S[b+j]>>i&1)c[i]|=1ull<<j;
   u al=m==64?~0ull:(1ull<<m)-1;u r[M]={0},h[M]={0};run(c,T,pre[0],r);
   for(size_t k=1;k<outs.size()&&al;k++){run(c,T,pre[k],h);for(int t=1;t<=T/2;t++)al&=~(h[t]^r[t]);}
   for(int j=0;j<m;j++)if(al>>j&1)N.push_back(first?(uint32_t)(b+j):S[b+j]);}
  S=N;first=false;if(T==8){FILE*f=fopen("hard.txt","w");for(size_t i=0;i<S.size();i+=3000)fprintf(f,"%x\n",S[i]);fclose(f);}printf("T %d survivors %zu of 134217728 (%zu outsides)\n",T,S.size(),outs.size());fflush(stdout);if(S.empty())break;}
 for(size_t i=0;i<S.size()&&i<12;i++)printf(" %07x",S[i]);puts("");}
