// long.cpp: crystal surroundings (from design json as text), store with value A or B, faults; follows many rounds. Own bit-parallel simulator, crystal at the rim.
// stdin: a b c T o K L1 L2 L3 ; E list (cells of the ball) ; A ; B.   argv: rounds, fault distance max, [gap for second fault, samples]
#include "sim.h"
#include <map>
#include <algorithm>
int a[3],T,o,K,L[3];int md(int x,int m){x%=m;return x<0?x+m:x;}
int di(int x,int y,int z){int p[3]={x,y,z},r=0;for(int i=0;i<3;i++){if(p[i]<0)r-=p[i];if(p[i]>=a[i])r+=p[i]-a[i]+1;}return r;}
uint64_t rnd(){static uint64_t s=88172645463325252ull;s^=s<<13;s^=s>>7;s^=s<<17;return s;}
int main(){int R,D,one;if(scanf("%d%d%d%d%d%d%d%d%d%d%d%d",a,a+1,a+2,&T,&o,&K,L,L+1,L+2,&R,&D,&one)!=12)return 2;
 std::vector<int> C(L[0]*L[1]*L[2],0);std::vector<std::array<int,3>> in[4];int m;for(int k=1;k<4;k++){scanf("%d",&m);in[k].resize(m);for(auto&p:in[k])scanf("%d%d%d",&p[0],&p[1],&p[2]);}
 auto id=[&](int x,int y,int z){return (md(z,L[2])*L[1]+md(y,L[1]))*L[0]+md(x,L[0]);};for(auto&p:in[3])C[id(p[0],p[1],p[2])]=1;
 int need=R*T+D+4;int N=need<=2*30-2?64:128;/* damage and rim meet only after 2*(N/2) ticks at the store */ int H=N/2;
 // crystal at every tick of a round, computed on the torus
 std::vector<std::vector<int>> cr(T+1);cr[0]=C;for(int t=0;t<T;t++){auto n=cr[t];for(int z=0;z<L[2];z++)for(int y=0;y<L[1];y++)for(int x=0;x<L[0];x++)if((x+y+z+t+o)&1){int s=cr[t][id(x+1,y,z)]+cr[t][id(x-1,y,z)]+cr[t][id(x,y+1,z)]+cr[t][id(x,y-1,z)]+cr[t][id(x,y,z+1)]+cr[t][id(x,y,z-1)];n[id(x,y,z)]^=(s>=2&&s<=4);}cr[t+1]=n;}
 bool ex=cr[T]==cr[0];if(!ex){puts("E crystal");return 0;}
 // full arrays of the pure crystal per phase: slice(t) holds cells with x+y+z+t+o even, value of time t
 auto slice=[&](int t,std::vector<W>&s,Sim&q){std::fill(s.begin(),s.end(),0);int ph=md(t,T);const auto&k=cr[ph==0&&t<0?0:ph];for(int z=0;z<N;z++)for(int y=0;y<N;y++)for(int x=0;x<N;x++)if(!((x+y+z-3*H+t+o)&1)&&k[id(x-H,y-H,z-H)])q.flip(s,x,y,z);};
 std::vector<std::vector<W>>P(T);{Sim q(N);for(int t=0;t<T;t++){P[t]=q.a;slice(t,P[t],q);}}
 auto step=[&](Sim&s,int t){s.step();const auto&d=P[md(t,T)];int w=s.w;for(int q=0;q<N;q++){memcpy(&s.a[s.id(q,0)],&d[s.id(q,0)],8*w);memcpy(&s.a[s.id(q,N-1)],&d[s.id(q,N-1)],8*w);memcpy(&s.a[s.id(0,q)],&d[s.id(0,q)],8*w);memcpy(&s.a[s.id(N-1,q)],&d[s.id(N-1,q)],8*w);}
  for(int z=0;z<N;z++)for(int y=0;y<N;y++){size_t i=s.id(y,z);s.a[i]^=(s.a[i]^d[i])&1;W h=W(1)<<63;s.a[i+w-1]^=(s.a[i+w-1]^d[i+w-1])&h;}};
 auto start=[&](int q){Sim s(N);s.a=P[0];s.b=P[T-1];if(q){auto put=[&](int x,int y,int z,int val){auto&v=((x+y+z+o)&1)?s.b:s.a;if(s.get(v,x+H,y+H,z+H)!=val)s.flip(v,x+H,y+H,z+H);};for(int x=0;x<a[0];x++)for(int y=0;y<a[1];y++)for(int z=0;z<a[2];z++)put(x,y,z,0);for(auto&p:in[2])put(p[0],p[1],p[2],1);}return s;};
 std::vector<std::vector<Sim>> ref(2);for(int q=0;q<2;q++){Sim s=start(q);ref[q].push_back(s);for(int t=1;t<=T;t++){step(s,t);ref[q].push_back(s);}if(!(q&&one)&&!(s.a==ref[q][0].a&&s.b==ref[q][0].b)){puts("P");return 0;}}
 auto dif=[&](const Sim&s,int q,int t,int r){int n=0;const Sim&f=ref[q][md(t,T)];for(int x=-r;x<a[0]+r;x++)for(int y=-r;y<a[1]+r;y++)for(int z=-r;z<a[2]+r;z++)if(di(x,y,z)<=r){n+=s.get(s.a,x+H,y+H,z+H)!=f.get(f.a,x+H,y+H,z+H);n+=s.get(s.b,x+H,y+H,z+H)!=f.get(f.b,x+H,y+H,z+H);}return n;};
 int bad=0;int Q=one?1:2;
 for(int q=0;q<Q;q++)for(int t0=0;t0<T;t0++)for(int x=-K;x<a[0]+K;x++)for(int y=-K;y<a[1]+K;y++)for(int z=-K;z<a[2]+K;z++)if(di(x,y,z)<=K&&!((x+y+z+t0+o)&1)){Sim s=ref[q][t0];s.flip(s.a,x+H,y+H,z+H);bool g=true;for(int t=t0+1;t<=R*T&&g;t++){step(s,t);if(t%T==0&&t>=2*T)g=!dif(s,q,t,t==R*T?D:0);}if(!g){printf("F %d %d %d %d %d\n",q,t0,x,y,z);bad++;}}
 if(!one)for(int q=0;q<2;q++)for(int t0=1;t0<=T;t0++){Sim s=ref[1-q][t0];const Sim&f=ref[q][t0];int r=t0%T?K:0;for(int x=-r;x<a[0]+r;x++)for(int y=-r;y<a[1]+r;y++)for(int z=-r;z<a[2]+r;z++)if(di(x,y,z)<=r){if(s.get(s.a,x+H,y+H,z+H)!=f.get(f.a,x+H,y+H,z+H))s.flip(s.a,x+H,y+H,z+H);if(s.get(s.b,x+H,y+H,z+H)!=f.get(f.b,x+H,y+H,z+H))s.flip(s.b,x+H,y+H,z+H);}
  bool g=true;for(int t=t0+1;t<=R*T&&g;t++){step(s,t);if(t%T==0&&t>=2*T)g=!dif(s,q,t,0);}if(!g){printf("X %d %d\n",q,t0);bad++;}}
 if(!bad)puts("OK");}
