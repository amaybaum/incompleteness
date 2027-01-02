// all one-colour seeds of k cells (+-1) in a 3x3x3 box; evolve T ticks in the flat vacuum (unwrapped); print those that stay small and send something away
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <vector>
using namespace std; const int H=34,N=2*H+4; typedef signed char C; static C A[N][N][N],B[N][N][N];
static inline int R(int m){return (m+1+300)/3-100;}
struct E{C (*a)[N][N],(*b)[N][N]; int lo[3],hi[3],n,mxv;
 void clear(){for(int x=lo[0]-2;x<=hi[0]+2;x++)for(int y=lo[1]-2;y<=hi[1]+2;y++){memset(&a[x][y][lo[2]-2],0,hi[2]-lo[2]+5);memset(&b[x][y][lo[2]-2],0,hi[2]-lo[2]+5);}}
 void step(){int m[3]={N,N,N},M[3]={0,0,0};n=0;for(int x=lo[0]-1;x<=hi[0]+1;x++)for(int y=lo[1]-1;y<=hi[1]+1;y++){C*o=a[x][y];const C*c=b[x][y],*p1=b[x+1][y],*p2=b[x-1][y],*p3=b[x][y+1],*p4=b[x][y-1];
   int z0=lo[2]-1,z1=hi[2]+1;int any=0;
   for(int z=z0;z<=z1;z++){short s=p1[z]+p2[z]+p3[z]+p4[z]+c[z-1]+c[z+1]+301;o[z]=(C)(((unsigned short)s*21846u>>16)-100-o[z]);}
   for(int z=z0;z<=z1;z++)any|=o[z]|c[z];
   if(any){if(x<m[0])m[0]=x;M[0]=x;if(y<m[1])m[1]=y;if(y>M[1])M[1]=y;for(int z=z0;z<=z1;z++)if(o[z]|c[z]){n+=(o[z]!=0)+(c[z]!=0);if(z<m[2])m[2]=z;if(z>M[2])M[2]=z;}}}
  // keep clear region covering old box
  for(int d=0;d<3;d++){glo[d]=min_(glo[d],m[d]);ghi[d]=max_(ghi[d],M[d]);lo[d]=m[d];hi[d]=M[d];} swap(a,b);}
 int glo[3],ghi[3]; static int min_(int a,int b){return a<b?a:b;} static int max_(int a,int b){return a>b?a:b;}
};

#include <random>
#include <map>
#include <array>
#include <cmath>
#include <string>
#include <algorithm>
// random resting clusters hit by one or more finite gliders; print clean outcomes in which the resting cells are changed
static int gl[5][4][4]={{{0,0,-1,1},{0,-1,0,1},{-1,0,0,1},{0,0,0,0}},{{0,0,0,2},{0,0,0,0},{0,0,0,0},{0,0,0,0}},{{1,0,0,1},{0,1,0,1},{0,0,1,1},{0,0,0,0}},{{1,1,0,1},{1,0,1,1},{0,1,1,1},{0,0,0,-1}},{{1,1,1,1},{1,0,0,-1},{0,1,0,-1},{0,0,1,-1}}};
template<class F>void glider(int t,const int*d,const int*o,int sg,F put){int k=t>=0?t/5:-((-t+4)/5),m=t-5*k;int s=(k&1)?-sg:sg;for(int i=0;i<4;i++){int*g=gl[m][i];if(g[3])put(o[0]+d[0]*(g[0]+k),o[1]+d[1]*(g[1]+k),o[2]+d[2]*(g[2]+k),s*g[3]);}}

// autonomous device: mirrors at 0 and (-D,-D,-D), glider bouncing between them, extra resting cells S; all one-cell errors in a margin
struct Dev{int D,s2;vector<array<int,4>> S;};
int off; // centre shift: device cells are put at c+off
static E e;
static inline C&at(C(*q)[N][N],int x,int y,int z){return q[H+x][H+y][H+z];}
void setup(const Dev&d){e.a=A;e.b=B;for(int k=0;k<3;k++){e.lo[k]=e.glo[k]=3;e.hi[k]=e.ghi[k]=N-4;}e.clear();
 off=d.D/2;auto put=[&](int x,int y,int z,int w){at(((x+y+z)&1)?e.a:e.b,x+off,y+off,z+off)+=w;}; if(off&1){/*parity of 3*off odd: absolute parity unchanged because slices chosen from device coordinates*/}
 put(0,0,0,-1);put(-d.D,-d.D,-d.D,d.s2);for(auto&c:d.S)put(c[0],c[1],c[2],c[3]);
 int dd[3]={1,1,1},o[3]={-7,-7,-7};glider(-1,dd,o,1,[&](int x,int y,int z,int w){at(e.a,x+off,y+off,z+off)+=w;});glider(0,dd,o,1,[&](int x,int y,int z,int w){at(e.b,x+off,y+off,z+off)+=w;});
 for(int k=0;k<3;k++){e.lo[k]=H-off-6;e.hi[k]=H+off+6;}}
int escaped;
// remove what has left the box |r|>r1 when separated by an empty shell
void absorb(int r1){bool far=false;for(int d=0;d<3;d++)far|=e.lo[d]<H-r1-3||e.hi[d]>H+r1+3;if(!far)return;
 for(int x=max(3,e.lo[0]);x<=min(N-4,e.hi[0]);x++)for(int y=max(3,e.lo[1]);y<=min(N-4,e.hi[1]);y++)for(int z=max(3,e.lo[2]);z<=min(N-4,e.hi[2]);z++)if(e.a[x][y][z]|e.b[x][y][z]){int r=max(max(abs(x-H),abs(y-H)),abs(z-H));if(r==r1||r==r1+1)return;}
 for(int x=e.lo[0];x<=e.hi[0];x++)for(int y=e.lo[1];y<=e.hi[1];y++)for(int z=e.lo[2];z<=e.hi[2];z++){int r=max(max(abs(x-H),abs(y-H)),abs(z-H));if(r>r1){if(e.a[x][y][z]|e.b[x][y][z])escaped++;e.a[x][y][z]=e.b[x][y][z]=0;}}}
int run(int T,int r1,int lim){for(int t=0;t<T;t++){e.step();if(e.n>lim)return t+1;if(t%5==4)absorb(r1);for(int d=0;d<3;d++)if(e.lo[d]<4||e.hi[d]>N-5)return t+1;}return 0;}
typedef vector<array<int,5>> Snap;
Snap snap(){Snap s;for(int x=e.lo[0];x<=e.hi[0];x++)for(int y=e.lo[1];y<=e.hi[1];y++)for(int z=e.lo[2];z<=e.hi[2];z++)if(e.a[x][y][z]|e.b[x][y][z])s.push_back({x-H,y-H,z-H,e.a[x][y][z],e.b[x][y][z]});return s;}

// one glider flying past resting cells S (track = main diagonal): which one-cell errors e does it remove, leaving S exact and itself on course?
int main(int ac,char**v){int K=atoi(v[1]);long n=atol(v[2]);mt19937 g(atoi(v[3]));int M=ac>4?atoi(v[4]):3;int T=90;
 vector<array<int,3>> cs;for(int x=-8;x<=8;x++)for(int y=-8;y<=8;y++)for(int z=0;z<4;z++){int a[3]={x,y,z};double c=(x+y+z)/3.0;if(max(max(fabs(x-c),fabs(y-c)),fabs(z-c))<=M)cs.push_back({x,y,z});}
 auto setup1=[&](vector<array<int,4>>&S,bool gl){e.a=A;e.b=B;for(int k=0;k<3;k++){e.lo[k]=e.glo[k]=3;e.hi[k]=e.ghi[k]=N-4;}e.clear();for(auto&c:S)at(((c[0]+c[1]+c[2])&1)?e.a:e.b,c[0],c[1],c[2])+=c[3];
   if(gl){int dd[3]={1,1,1},o[3]={-9,-9,-9};glider(-1,dd,o,1,[&](int x,int y,int z,int w){at(e.a,x,y,z)+=w;});glider(0,dd,o,1,[&](int x,int y,int z,int w){at(e.b,x,y,z)+=w;});}
   for(int k=0;k<3;k++){e.lo[k]=H-14;e.hi[k]=H+14;}};
 long comp=0,tot=0,he=0,fat=0;long N1=K==1?cs.size()*2:n;for(long i=0;i<N1;i++){vector<array<int,4>> S;
   if(K==1){auto&c=cs[i/2];S.push_back({c[0],c[1],c[2],i%2?1:-1});}
   else for(int k=0;k<K;k++){for(;;){auto c=cs[g()%cs.size()];if(k){int j=g()%4;auto b=S[0];for(int d=0;d<3;d++)c[d]=b[d]+(int)(g()%7)-3;(void)j;}S.push_back({c[0],c[1],c[2],g()%2?1:-1});break;}}
   setup1(S,false);Snap s0=snap();escaped=0;if(run(4,40,60)||snap()!=s0)continue; // S rests
   setup1(S,true);escaped=0;if(run(T,40,60))continue;int in=0;Snap sg=snap();
   // expect S (state at T=90 = 2 mod 4 -> sign flipped) + glider at org+18
   {setup1(S,false);run(2,40,60);Snap want=snap();vector<array<int,5>> w=want;map<array<int,3>,array<int,2>> G;int dd[3]={1,1,1},o[3]={-9,-9,-9};glider(89,dd,o,1,[&](int x,int y,int z,int q){G[{x,y,z}][0]+=q;});glider(90,dd,o,1,[&](int x,int y,int z,int q){G[{x,y,z}][1]+=q;});for(auto&p:G)w.push_back({p.first[0],p.first[1],p.first[2],p.second[0],p.second[1]});sort(w.begin(),w.end());if(w!=sg)continue;}
   comp++;int h=0,f=0,c=0;string hl;
   int lo[3]={99,99,99},hi[3]={-99,-99,-99};for(auto&q:S)for(int d=0;d<3;d++){lo[d]=min(lo[d],q[d]-2);hi[d]=max(hi[d],q[d]+2);}
   for(int x=lo[0];x<=hi[0];x++)for(int y=lo[1];y<=hi[1];y++)for(int z=lo[2];z<=hi[2];z++)for(int w=1;w>=-1;w-=2){auto S2=S;S2.push_back({x,y,z,w});setup1(S2,true);escaped=0;tot++;if(run(T,40,70)){f++;continue;}Snap q=snap();if(q.size()<=sg.size())continue;
      // all of sg contained in q, extra cells far from S
      int m=0;bool ok=true;map<array<int,3>,array<int,2>>G;for(auto&t:sg)G[{t[0],t[1],t[2]}]={t[3],t[4]};for(auto&t:q){auto it=G.find({t[0],t[1],t[2]});if(it!=G.end()){if(it->second[0]!=t[3]||it->second[1]!=t[4])ok=false;m++;}else{bool nr=true;for(int d=0;d<3;d++)nr&=t[d]>=lo[d]-2&&t[d]<=hi[d]+2;if(nr)ok=false;}}
      if(ok&&m==(int)sg.size()){ // must not be passive healing
         setup1(S2,false);escaped=0;run(4,40,90);Snap r0=snap();setup1(S2,false);bool rest=r0==snap();h++;char b[60];sprintf(b,"%d,%d,%d,%d%s;",x,y,z,w,rest?"":"p");hl+=b;}}
   he+=h;fat+=f;if(h){printf("R %d %d S ",h,f);for(auto&q:S)printf("%d,%d,%d,%d;",q[0],q[1],q[2],q[3]);printf(" E %s\n",hl.c_str());}}
 fprintf(stderr,"K %d tried %ld compatible %ld error cases %ld healed %ld fatal %ld\n",K,N1,comp,tot,he,fat);
}
