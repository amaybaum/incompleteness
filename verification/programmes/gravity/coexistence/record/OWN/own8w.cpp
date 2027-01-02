// own check: 8x8 background, raw rule q=2 on a torus 24 x 24 x 192, 64 runs at once. All pairs: first error at (x0,y0,0) on slice 0 or 1,
// second error within Chebyshev distance 3, up to 3 ticks later. Reports the maximal number of wrong cells late in the run.
#include <cstdint>
#include <cstdio>
#include <vector>
#include <cstdlib>
#include <algorithm>
using namespace std; typedef uint64_t u;
const char*S[8]={"01000001","11011110","00100010","10101101","10010100","11011010","00100010","10111101"};
const int A=32,Z=320; int T=140;
inline int id(int x,int y,int z){return (((x+A)%A)*A+(y+A)%A)*Z+(z+Z)%Z;}
inline int bg(int t,int x,int y){return (S[(x+A)%8][(y+A)%8]-'0')^((t/2)&1);}
void step(vector<u>&a,const vector<u>&b){
 for(int x=0;x<A;x++)for(int y=0;y<A;y++){const u*p=&b[id(x+1,y,0)],*q=&b[id(x-1,y,0)],*r=&b[id(x,y+1,0)],*s=&b[id(x,y-1,0)],*m=&b[id(x,y,0)];u*o=&a[id(x,y,0)];
  for(int z=0;z<Z;z++){u e=p[z],f=q[z],g=r[z],h=s[z],k=m[z+1==Z?0:z+1],l=m[z?z-1:Z-1];
   u s1=e^f^g,c1=(e&f)|(g&(e^f)),s2=h^k^l,c2=(h&k)|(l&(h^k)),b0=s1^s2,k0=s1&s2,b1=c1^c2^k0,b2=(c1&c2)|(k0&(c1^c2));
   o[z]^=(b1&~b2)|(b2&~b1&~b0);}}}
int main(int c,char**v){ int from=atoi(v[1]),to=atoi(v[2]); struct P{int x,y,ph,dx,dy,dz,dt;}; vector<P> ps;
 for(int x=0;x<8;x++)for(int y=0;y<8;y++){int w=x*8+y; if(w<from||w>=to)continue; for(int ph=0;ph<4;ph++)for(int dt=0;dt<=56;dt++)for(int dx=-8;dx<=8;dx++)for(int dy=-8;dy<=8;dy++)for(int dz=-2;dz<=2;dz++){ if((dx+dy+dz+dt)&1)continue; if(abs(dx)+abs(dy)>8||rand()%40)continue; if(dt==0&&(dz<0||(dz==0&&(dy<0||(dy==0&&dx<=0)))))continue; ps.push_back({x,y,ph,dx,dy,dz,dt});}}
 int mx35=0,mxT=0; long grow=0;
 for(size_t k=0;k<ps.size();k+=64){int n=min<size_t>(64,ps.size()-k); vector<u>a(A*A*Z),b(A*A*Z),a0,b0; // group shares nothing: phase handled per run by building per bit
  for(int i=0;i<n;i++){P&p=ps[k+i];for(int x=0;x<A;x++)for(int y=0;y<A;y++){u f=1ull<<i; if(bg(p.ph,x,y))for(int z=0;z<Z;z++)a[id(x,y,z)]|=f; if(bg(p.ph+1,x,y))for(int z=0;z<Z;z++)b[id(x,y,z)]|=f;}}
  auto flip=[&](int t){for(int i=0;i<n;i++){P&p=ps[k+i]; if(t==0)b[id(p.x+12,p.y+12,20)]^=1ull<<i; if(t==p.dt)b[id(p.x+12+p.dx,p.y+12+p.dy,20+p.dz)]^=1ull<<i;}};
  flip(0); vector<int> w35(64);
  for(int t=1;t<=T;t++){step(a,b);swap(a,b);flip(t); if(t==84||t==85||t==T-1||t==T){ vector<int> w(64); for(int x=0;x<A;x++)for(int y=0;y<A;y++){u ref=0;for(int i=0;i<n;i++)if(bg(ps[k+i].ph+1+t,x,y))ref|=1ull<<i; for(int z=0;z<Z;z++){u d=b[id(x,y,z)]^ref; while(d){w[__builtin_ctzll(d)]++;d&=d-1;}}}
     for(int i=0;i<n;i++){ if(t<=85)w35[i]=max(w35[i],w[i]); else if(t==T){mxT=max(mxT,w[i]);mx35=max(mx35,w35[i]);if(w[i]>w35[i]+2)grow++;}}}}
 }
 printf("cells %d-%d pairs %zu, most wrong cells at ticks 84-85: %d, at tick %d: %d, runs that got larger by more than 2: %ld\n",from,to,ps.size(),mx35,T,mxT,grow);}
