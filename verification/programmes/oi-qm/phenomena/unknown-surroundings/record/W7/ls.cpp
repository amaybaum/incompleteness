// Search for contents of an n-box that keep the centre's history longest.  Raw rule, full 3-D, one half-world, cone of radius T so no walls.
// Outside battery: per octant-of-directions biased random, constants, stripes, plane waves f(t+v.r), stacks of plane waves in slabs of thickness 2..4.
// pen(x) = first tick at which two outsides of the battery give different values at the centre.  An upper bound for the true penetration tick of x.
#include <cstdio>
#include <array>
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
static int di,dj,dk;static vector<int> idx;static inline int ix(int x,int y,int z){return ((x+M)*W+y+M)*W+z+M;}static inline bool inb(int x,int y,int z){return x<=di&&y<=dj&&z<=dk;}
static vector<u> mk(){ // 64 outsides
 vector<u> v;int kd[64],V[64],ax[64];double p[64];static bool fz[64][200][200];static int sl[64][400];int st[64];static uint32_t oc[64];
 for(int k=0;k<64;k++){kd[k]=g()%8;V[k]=g()%8;ax[k]=g()%3;p[k]=(1+g()%9)/10.;st[k]=g();oc[k]=g();int c=0,left=0;for(int i=0;i<400;i++){if(!left){c++;left=2+g()%3;}sl[k][i]=c%200;left--;}
   for(int a=0;a<200;a++)for(int b=0;b<200;b++)fz[k][a][b]=(g()%1000)<p[k]*1000;}
 cone([&](int x,int y,int z){u r=0;int s=(x+y+z)&1;for(int k=0;k<64;k++){int b;int c=s+((V[k]&1)?-x:x)+((V[k]&2)?-y:y)+((V[k]&4)?-z:z);
   switch(kd[k]){case 0:b=fz[k][0][c+100];break;case 1:case 2:{int q=ax[k]==0?x:ax[k]==1?y:z;b=fz[k][sl[k][q+200]][c+100];}break;
    case 3:b=oc[k]>>((x>0)+2*(y>0)+4*(z>0))&1;break;case 4:b=((ax[k]?x:z)+y+st[k])&1;break;default:b=(g()%1000)<p[k]*1000;}
   r|=(u)b<<k;}v.push_back(r);});return v;}
static int run(const vector<u>&P,const vector<char>&c,u*ref,int cap,u*diff){ // returns first tick with difference (within word or against ref), fills ref
 size_t i=0;cone([&](int x,int y,int z){X[x+M][y+M][z+M]=inb(x,y,z)?(c[idx[ix(x,y,z)]]?~0ull:0):P[i];i++;});
 for(int t=1+((0));t<cap;t++){int nt=t+1;int r=T+1-nt;if(r<0)break;for(int x=-r;x<=r;x++)for(int y=-(r-abs(x));y<=r-abs(x);y++){int q=r-abs(x)-abs(y);int z0=-q;if((z0+x+y+nt)&1)z0++;for(int z=z0;z<=q;z+=2){
   u*p=&X[x+M][y+M][z+M];u a=0,b=0,h=0;u e[6]={p[W*W],p[-W*W],p[W],p[-W],p[1],p[-1]};for(u v:e){u c1=a&v;a^=v;u c2=b&c1;b^=c1;h^=c2;}*p^=(b&~h)|(h&~b&~a);}}
  if(nt%2==0){u v=X[M][M][M];if(ref[nt]>1)ref[nt]=v&1;u d=v^(ref[nt]?~0ull:0);if(d){*diff=d;return nt;}}}
 return cap+1;}
static vector<vector<u>> B;
static double score(const vector<char>&c,int nb,int&pt){u ref[128];for(u&r:ref)r=2;int cap=T;double cnt=0;pt=T+1;for(int k=0;k<nb;k++){u d=0;int t=run(B[k],c,ref,cap,&d);if(t<pt){pt=t;cap=t;cnt=__builtin_popcountll(d);}else if(t==pt&&t<=T)cnt+=__builtin_popcountll(d);}
 return pt-cnt/(64.*nb+1);} // later refs may shift counts slightly; only a search guide
// local-search CEGAR: grow a small set of outsides that no content found by local search survives; write it for octant.py
static u diffmask(const vector<u>&P,const vector<char>&c,u ref_known,u*ref,bool setref){size_t i=0;cone([&](int x,int y,int z){X[x+M][y+M][z+M]=inb(x,y,z)?(c[idx[ix(x,y,z)]]?~0ull:0):P[i];i++;});u D=0;int par=ref_known;
 for(int t=1;t<T;t++){int nt=t+1;int r=T+1-nt;for(int x=-r;x<=r;x++)for(int y=-(r-abs(x));y<=r-abs(x);y++){int q=r-abs(x)-abs(y);int z0=-q;if((z0+x+y+nt+par)&1)z0++;for(int z=z0;z<=q;z+=2){
   u*p=&X[x+M][y+M][z+M];u a=0,b=0,h=0;u e[6]={p[W*W],p[-W*W],p[W],p[-W],p[1],p[-1]};for(u v:e){u c1=a&v;a^=v;u c2=b&c1;b^=c1;h^=c2;}*p^=(b&~h)|(h&~b&~a);}}
  if(nt%2==par){u v=X[M][M][M];if(setref)ref[nt]=(v&1)?~0ull:0;D|=v^ref[nt];}}return D;}
int main(int ac,char**av){di=atoi(av[1]);dj=atoi(av[2]);dk=atoi(av[3]);int par=atoi(av[4]);T=atoi(av[5]);double secs=atof(av[6]);g.seed(atoi(av[7]));const char*fn=av[8];
 idx.assign(W*W*W,-1);int N=0;vector<array<int,3>>pos;cone([&](int x,int y,int z){if(inb(x,y,z)){idx[ix(x,y,z)]=N++;pos.push_back({x,y,z});}});
 vector<vector<char>>sel;vector<vector<u>>sw;size_t CN=0;cone([&](int,int,int){CN++;});
 auto add=[&](const vector<char>&o){if(sel.size()%64==0)sw.push_back(vector<u>(CN,0));int k=sel.size()%64;for(size_t i=0;i<CN;i++)if(o[i])sw.back()[i]|=1ull<<k;sel.push_back(o);};
 add(vector<char>(CN,0));add(vector<char>(CN,1));clock_t t0=clock();auto el=[&]{return (clock()-t0)/(double)CLOCKS_PER_SEC;};
 vector<int>nr;for(int i=0;i<N;i++)if(abs(pos[i][0])+abs(pos[i][1])+abs(pos[i][2])<T)nr.push_back(i);
 auto cost=[&](const vector<char>&c){u ref[64];int s=0;for(size_t w=0;w<sw.size();w++){int m=sel.size()-64*w;u al=m>=64?~0ull:(1ull<<m)-1;s+=__builtin_popcountll(diffmask(sw[w],c,par,ref,w==0)&al);}return s;};
 vector<vector<char>>pool;double last=0;long ev=0,surv=0,hardest=0;vector<vector<u>>bat;for(int i=0;i<40;i++)bat.push_back(mk());
 while(el()<secs){vector<char>c(N);int m=g()%4;if(m==3&&pool.size()){c=pool[g()%pool.size()];}else for(int i=0;i<N;i++)c[i]=m==0?0:m==1?((pos[i][0]+pos[i][1])&1):g()&1;
  int s=cost(c),fail=0;while(s>0&&fail<1500&&el()<secs){auto d=c;int k=1+g()%3;while(k--)d[nr[g()%nr.size()]]^=1;int q=cost(d);ev++;if(q<=s){if(q<s)fail=0;s=q;c=d;}fail++;}
  if(s==0){surv++;last=el();if(pool.size()<40)pool.push_back(c);else pool[g()%40]=c;for(int i=0;i<4;i++)bat[g()%bat.size()]=mk();
   u ref[64];int bs=0,bw=0,bk=0;vector<u>km(bat.size());vector<vector<int>>cnt(bat.size(),vector<int>(64,0));bool any=false;
   diffmask(sw[0],c,par,ref,true);for(size_t w=0;w<bat.size();w++){km[w]=diffmask(bat[w],c,par,ref,false);if(km[w])any=true;}
   if(!any){int tries=0;while(!any&&tries++<3000){bat[0]=mk();km[0]=diffmask(bat[0],c,par,ref,false);any=km[0]!=0;}for(size_t w=1;w<bat.size();w++)km[w]=0;}
   if(!any){printf("content survives %d outsides: ",3000*64);for(int i=0;i<N;i++)if(c[i])printf("(%d,%d,%d)",pos[i][0]-di,pos[i][1]-dj,pos[i][2]-dk);puts("");hardest=1;break;}
   for(size_t q=0;q<pool.size();q+=1+pool.size()/12){diffmask(sw[0],pool[q],par,ref,true);for(size_t w=0;w<bat.size();w++)if(km[w]){u d=diffmask(bat[w],pool[q],par,ref,false)&km[w];while(d){int k=__builtin_ctzll(d);d&=d-1;cnt[w][k]++;}}}
   for(size_t w=0;w<bat.size();w++)for(int k=0;k<64;k++)if((km[w]>>k&1)&&cnt[w][k]>=bs){bs=cnt[w][k];bw=w;bk=k;}
   vector<char>o(CN);for(size_t i=0;i<CN;i++)o[i]=bat[bw][i]>>bk&1;add(o);}}
 printf("depth (%d,%d,%d) par %d T %d: %zu outsides, %ld survivors killed, last at %.0fs of %.0fs, %ld evals%s\n",di,dj,dk,par,T,sel.size(),surv,last,el(),ev,hardest?" STOPPED":"");
 FILE*f=fopen(fn,"w");for(auto&o:sel){for(char b:o)fputc('0'+b,f);fputc('\n',f);}fclose(f);}
