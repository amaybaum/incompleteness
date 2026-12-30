// multi.cpp: many second patterns in one crystal; one flip within distance K of the store; follows R rounds on 64^3
#include "sim.h"
#include <map>
#include <algorithm>
#include <ctime>
int a[3],T,o,L[3];int md(int x,int m){x%=m;return x<0?x+m:x;}
int di(int x,int y,int z){int p[3]={x,y,z},r=0;for(int i=0;i<3;i++){if(p[i]<0)r-=p[i];if(p[i]>=a[i])r+=p[i]-a[i]+1;}return r;}
int main(int c,char**v){int R=atoi(v[1]),K=atoi(v[2]);double lim=atof(v[3]);if(scanf("%d%d%d%d%d%d%d%d",a,a+1,a+2,&T,&o,L,L+1,L+2)!=8)return 1;std::vector<int>C(L[0]*L[1]*L[2]);int m,x,y,z,n;
 auto id=[&](int x,int y,int z){return (md(z,L[2])*L[1]+md(y,L[1]))*L[0]+md(x,L[0]);};scanf("%d",&m);while(m--){scanf("%d%d%d",&x,&y,&z);C[id(x,y,z)]=1;}
 const int N=64,H=32;std::vector<std::vector<int>>cr(T+1);cr[0]=C;for(int t=0;t<T;t++){auto q=cr[t];for(z=0;z<L[2];z++)for(y=0;y<L[1];y++)for(x=0;x<L[0];x++)if((x+y+z+t+o)&1){int s=cr[t][id(x+1,y,z)]+cr[t][id(x-1,y,z)]+cr[t][id(x,y+1,z)]+cr[t][id(x,y-1,z)]+cr[t][id(x,y,z+1)]+cr[t][id(x,y,z-1)];q[id(x,y,z)]^=(s>=2&&s<=4);}cr[t+1]=q;}
 std::vector<std::vector<W>>P(T);for(int t=0;t<T;t++){Sim q(N);for(z=0;z<N;z++)for(y=0;y<N;y++)for(x=0;x<N;x++)if(!((x+y+z-3*H+t+o)&1)&&cr[t][id(x-H,y-H,z-H)])q.flip(q.a,x,y,z);P[t]=q.a;}
 auto step=[&](Sim&s,int t){s.step();const auto&d=P[md(t,T)];int w=s.w;for(int q=0;q<N;q++){memcpy(&s.a[s.id(q,0)],&d[s.id(q,0)],8*w);memcpy(&s.a[s.id(q,N-1)],&d[s.id(q,N-1)],8*w);memcpy(&s.a[s.id(0,q)],&d[s.id(0,q)],8*w);memcpy(&s.a[s.id(N-1,q)],&d[s.id(N-1,q)],8*w);}for(int z=0;z<N;z++)for(int y=0;y<N;y++){size_t i=s.id(y,z);W h=1|W(1)<<63;s.a[i]^=(s.a[i]^d[i])&h;}};
 std::vector<std::array<int,3>>sup;
 auto test=[&](const std::vector<std::array<int,3>>&D,int&tot,int&store,int&dec){Sim s0(N);s0.a=P[0];s0.b=P[T-1];for(auto&p:D)s0.flip(((p[0]+p[1]+p[2]+o)&1)?s0.b:s0.a,p[0]+H,p[1]+H,p[2]+H);std::vector<Sim>f{s0};for(int t=1;t<=T;t++){Sim s=f.back();step(s,t);f.push_back(s);}if(f[T].a!=s0.a||f[T].b!=s0.b)return false;tot=store=dec=0;
  for(int t0=0;t0<T;t0++)for(int x=-K;x<a[0]+K;x++)for(int y=-K;y<a[1]+K;y++)for(int z=-K;z<a[2]+K;z++)if(di(x,y,z)<=K&&!((x+y+z+t0+o)&1)){Sim s=f[t0];s.flip(s.a,x+H,y+H,z+H);tot++;bool g=true,gd=true;for(int t=t0+1;t<=R*T;t++){step(s,t);if(t%T==0&&t>=2*T){for(int X=0;X<a[0];X++)for(int Y=0;Y<a[1];Y++)for(int Z=0;Z<a[2];Z++){auto&u=((X+Y+Z+o)&1)?s.b:s.a;auto&r=((X+Y+Z+o)&1)?s0.b:s0.a;if(s.get(u,X+H,Y+H,Z+H)!=s0.get(r,X+H,Y+H,Z+H))g=false;}int e=0;for(auto&p:sup){auto&u=((p[0]+p[1]+p[2]+o)&1)?s.b:s.a;auto&r=((p[0]+p[1]+p[2]+o)&1)?s0.b:s0.a;e+=s.get(u,p[0]+H,p[1]+H,p[2]+H)!=s0.get(r,p[0]+H,p[1]+H,p[2]+H);}if(2*e>=(int)sup.size())gd=false;}}store+=!g;dec+=!gd;}return true;};
 int k;scanf("%d",&k);clock_t c0=clock();int best=1e9,done=0,bd=1e9;std::vector<std::array<int,3>>none;
 for(int i=0;i<k&&(clock()-c0)/1e6<lim;i++){scanf("%d",&n);sup.resize(n);for(auto&p:sup)scanf("%d%d%d",&p[0],&p[1],&p[2]);int t,s,d,t2,s2,d2;if(!test(sup,t,s,d)){puts("PROGRAM ERROR: does not return");return 1;}test(none,t2,s2,d2);done++;if(!i)printf("value A alone: flips %d, store ever wrong %d\n",t2,s2);int w=d+d2;if(w<bd||(w==bd&&s+s2<best)){bd=w;best=s+s2;printf("pattern %d size %d: value B store ever wrong %d of %d; value by majority wrong: A %d, B %d\n",i,n,s,t,d2,d);fflush(stdout);}}
 printf("patterns tested %d, best: majority wrong %d, store wrong %d\n",done,bd,best);}
