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

// complete list: glider on the main diagonal, error blinker w at e (offset from the track <=M), S = two resting blinkers within 2 of e; events in which e disappears and S is exact afterwards
int main(int ac,char**v){int M=atoi(v[1]),part=atoi(v[2]),parts=atoi(v[3]);int T=80;long runs=0,ev=0;
 vector<array<int,3>> es;for(int x=-6;x<=8;x++)for(int y=x;y<=8;y++)for(int z=y;z<=8;z++){int s=x+y+z;if(s<0||s>=6)continue;double c=s/3.0;if(max(max(fabs(x-c),fabs(y-c)),fabs(z-c))<=M)es.push_back({x,y,z});}
 fprintf(stderr,"error sites %zu\n",es.size());
 vector<array<int,4>> nb;for(int x=-2;x<=2;x++)for(int y=-2;y<=2;y++)for(int z=-2;z<=2;z++)if(x||y||z)for(int w=1;w>=-1;w-=2)nb.push_back({x,y,z,w});
 auto load=[&](vector<array<int,4>>&S){e.a=A;e.b=B;for(int k=0;k<3;k++){e.lo[k]=e.glo[k];e.hi[k]=e.ghi[k];}e.clear();for(int k=0;k<3;k++){e.lo[k]=H+S[0][k];e.hi[k]=H+S[0][k];}
   auto pt=[&](int x,int y,int z,int w,bool sl){at(sl?e.a:e.b,x,y,z)+=w;int q[3]={x,y,z};for(int k=0;k<3;k++){e.lo[k]=min(e.lo[k],H+q[k]);e.hi[k]=max(e.hi[k],H+q[k]);}};
   for(auto&c:S)pt(c[0],c[1],c[2],c[3],(c[0]+c[1]+c[2])&1); // origin even on slice 0; glider org -9 (odd) fits
   int dd[3]={1,1,1},o[3]={-7,-7,-7};glider(-1,dd,o,1,[&](int x,int y,int z,int w){pt(x,y,z,w,true);});glider(0,dd,o,1,[&](int x,int y,int z,int w){pt(x,y,z,w,false);});
   for(int k=0;k<3;k++){e.glo[k]=e.lo[k];e.ghi[k]=e.hi[k];}};
 for(int k=0;k<3;k++){e.glo[k]=3;e.ghi[k]=N-4;}
 for(size_t ei=part;ei<es.size();ei+=parts)for(int we=1;we>=-1;we-=2)for(size_t i=0;i<nb.size();i++)for(size_t j=i+1;j<nb.size();j++){auto p=nb[i],q=nb[j];if(p[0]==q[0]&&p[1]==q[1]&&p[2]==q[2])continue;
   auto E0=es[ei];vector<array<int,4>> S={{E0[0]+p[0],E0[1]+p[1],E0[2]+p[2],p[3]},{E0[0]+q[0],E0[1]+q[1],E0[2]+q[2],q[3]}};
   // S+e must rest: neighbour sums
   auto S3=S;S3.push_back({E0[0],E0[1],E0[2],we});bool rest=true;{map<array<int,3>,int>Q;for(auto&c:S3)for(int d=0;d<3;d++)for(int u=-1;u<=1;u+=2){array<int,3>r={c[0],c[1],c[2]};r[d]+=u;Q[r]+=c[3];}for(auto&m:Q)if(abs(m.second)>1)rest=false;}
   if(!rest)continue; runs++;load(S3);bool bad=false;for(int t=0;t<T;t++){e.step();if(e.n>45){bad=true;break;}bool ed=false;for(int d=0;d<3;d++)ed|=e.lo[d]<4||e.hi[d]>N-5;if(ed){bad=true;break;}}
   if(bad)continue;int cnt=0;bool ok=at(e.a,E0[0],E0[1],E0[2])==0&&at(e.b,E0[0],E0[1],E0[2])==0;if(!ok)continue;
   for(auto&c:S)ok&=(((c[0]+c[1]+c[2])&1)?at(e.a,c[0],c[1],c[2]):at(e.b,c[0],c[1],c[2]))==c[3];if(!ok)continue;
   for(int x=-4;x<=4;x++)for(int y=-4;y<=4;y++)for(int z=-4;z<=4;z++){int X=E0[0]+x,Y=E0[1]+y,Z=E0[2]+z;cnt+=(at(e.a,X,Y,Z)!=0)+(at(e.b,X,Y,Z)!=0);}
   if(cnt!=2)continue;ev++;
   printf("V %d,%d,%d,%d | %d,%d,%d,%d;%d,%d,%d,%d | n%d\n",E0[0],E0[1],E0[2],we,S[0][0],S[0][1],S[0][2],S[0][3],S[1][0],S[1][1],S[1][2],S[1][3],e.n);fflush(stdout);}
 fprintf(stderr,"runs %ld events %ld\n",runs,ev);
}
