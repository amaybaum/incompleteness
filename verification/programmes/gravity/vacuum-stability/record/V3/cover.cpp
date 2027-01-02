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

// device given by raw cells on two slices (stdin: x y z a b), period P; errors at every step tau of the period, all cells within mar of the device cells, both signs, right colour
#include <iostream>
int main(int ac,char**v){int P=atoi(v[1]),mar=atoi(v[2]),dt=atoi(v[3]),r1=atoi(v[4]),np=atoi(v[5]);vector<array<int,5>> C;int x,y,z,a,b;while(cin>>x>>y>>z>>a>>b)C.push_back({x,y,z,a,b});
 e.a=A;e.b=B;for(int k=0;k<3;k++){e.glo[k]=3;e.ghi[k]=N-4;}
 // which colour: cells with a!=0 have parity pa, b!=0 parity 1-pa
 int pb=-1;for(auto&c:C){if(c[4])pb=(c[0]+c[1]+c[2])&1;else if(c[3])pb=1-((c[0]+c[1]+c[2])&1);}
 auto load=[&](Snap&s){for(int k=0;k<3;k++){e.lo[k]=max(3,e.glo[k]);e.hi[k]=min(N-4,e.ghi[k]);}e.clear();e.a=A;e.b=B;for(auto&c:s){at(e.a,c[0],c[1],c[2])=c[3];at(e.b,c[0],c[1],c[2])=c[4];}
   for(int k=0;k<3;k++){e.glo[k]=e.lo[k]=99;e.ghi[k]=e.hi[k]=-1;}for(auto&c:s)for(int k=0;k<3;k++){e.lo[k]=min(e.lo[k],H+c[k]);e.hi[k]=max(e.hi[k],H+c[k]);}for(int k=0;k<3;k++){e.glo[k]=e.lo[k];e.ghi[k]=e.hi[k];}};
 vector<Snap> orb;Snap s=C;load(s);for(int t=0;t<P;t++){orb.push_back(snap());escaped=0;run(1,r1,200);} if(snap()!=orb[0]){puts("not periodic");return 1;}
 // sites near any resting/gliding position over the period
 map<array<int,3>,int> near;for(auto&o:orb)for(auto&c:o)for(int i=-mar;i<=mar;i++)for(int j=-mar;j<=mar;j++)for(int k=-mar;k<=mar;k++)near[{c[0]+i,c[1]+j,c[2]+k}]=1;
 long res[4]={0,0,0,0};map<array<int,4>,vector<int>> H1;
 for(int tau=0;tau<P;tau+=dt)for(auto&p:near){auto c=p.first;if((((c[0]+c[1]+c[2])&1)^((tau)&1))!=pb)continue;for(int w=1;w>=-1;w-=2){load(orb[tau]);for(int k=0;k<3;k++){e.lo[k]=min(e.lo[k],H+c[k]);e.hi[k]=max(e.hi[k],H+c[k]);e.glo[k]=min(e.glo[k],e.lo[k]);e.ghi[k]=max(e.ghi[k],e.hi[k]);}
    at(e.b,c[0],c[1],c[2])+=w;escaped=0;int f=run(np*P,r1,110);int k;if(f)k=3;else{Snap q=snap();if(q==orb[tau])k=0;else{map<array<int,3>,array<int,2>>M;for(auto&u:q)M[{u[0],u[1],u[2]}]={u[3],u[4]};for(auto&u:orb[tau]){auto&m=M[{u[0],u[1],u[2]}];m[0]-=u[3];m[1]-=u[4];}int df=0;bool sp=false;for(auto&m:M)if(m.second[0]||m.second[1]){df++;sp|=m.first==c;}k=(df==1&&sp)?1:2;}}
    res[k]++;if(k==0)H1[{c[0],c[1],c[2],w}].push_back(tau);}}
 long T=res[0]+res[1]+res[2]+res[3];printf("sites %zu cases %ld healed %ld harmless %ld changed %ld fatal %ld\n",near.size(),T,res[0],res[1],res[2],res[3]);
 if(ac>6)for(auto&h:H1){printf("  %d,%d,%d %+d:",h.first[0],h.first[1],h.first[2],h.first[3]);for(int t:h.second)printf(" %d",t);puts("");}
}
