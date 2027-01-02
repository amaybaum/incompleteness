// long.cpp: crystal surroundings (from design json as text), store with value A or B, faults; follows many rounds. Own bit-parallel simulator, crystal at the rim.
// stdin: a b c T o K L1 L2 L3 ; E list (cells of the ball) ; A ; B.   argv: rounds, fault distance max, [gap for second fault, samples]
#include "sim.h"
#include <map>
#include <algorithm>
int a[3],T,o,K,L[3];int md(int x,int m){x%=m;return x<0?x+m:x;}
int di(int x,int y,int z){int p[3]={x,y,z},r=0;for(int i=0;i<3;i++){if(p[i]<0)r-=p[i];if(p[i]>=a[i])r+=p[i]-a[i]+1;}return r;}
uint64_t rnd(){static uint64_t s=88172645463325252ull;s^=s<<13;s^=s>>7;s^=s<<17;return s;}
int main(int c,char**v){int R=atoi(v[1]),FD=atoi(v[2]),gap=c>3?atoi(v[3]):0,samp=c>4?atoi(v[4]):0;scanf("%d%d%d%d%d%d%d%d%d",a,a+1,a+2,&T,&o,&K,L,L+1,L+2);
 std::vector<int> C(L[0]*L[1]*L[2],-1);std::vector<std::array<int,3>> in[4];int m;for(int k=0;k<4;k++){scanf("%d",&m);in[k].resize(m);for(auto&p:in[k])scanf("%d%d%d",&p[0],&p[1],&p[2]);}
 auto id=[&](int x,int y,int z){return (md(z,L[2])*L[1]+md(y,L[1]))*L[0]+md(x,L[0]);};
 // the design lists only the cells that are 1; every cell of the unit cell lies in the ball
 std::fill(C.begin(),C.end(),0);for(auto&p:in[3])C[id(p[0],p[1],p[2])]=1;
 {int bad=0;for(auto&p:in[0]);std::map<std::array<int,3>,int>E;for(auto&p:in[0])E[p]=1;for(auto&p:in[1])E[p]=1;int N=2*T;for(int x=-N;x<a[0]+N;x++)for(int y=-N;y<a[1]+N;y++)for(int z=-N;z<a[2]+N;z++)if(di(x,y,z)<=N&&(E.count({x,y,z})?1:0)!=C[id(x,y,z)])bad++;printf("surroundings are the crystal with A in the store: %s; ones per unit cell %d of %zu\n",bad?"NO":"yes",(int)std::count(C.begin(),C.end(),1),C.size());}
 int need=R*T+8;int N=need<=62?128:192;int H=N/2;
 // crystal at every tick of a round, computed on the torus
 std::vector<std::vector<int>> cr(T+1);cr[0]=C;for(int t=0;t<T;t++){auto n=cr[t];for(int z=0;z<L[2];z++)for(int y=0;y<L[1];y++)for(int x=0;x<L[0];x++)if((x+y+z+t+o)&1){int s=cr[t][id(x+1,y,z)]+cr[t][id(x-1,y,z)]+cr[t][id(x,y+1,z)]+cr[t][id(x,y-1,z)]+cr[t][id(x,y,z+1)]+cr[t][id(x,y,z-1)];n[id(x,y,z)]^=(s>=2&&s<=4);}cr[t+1]=n;}
 bool ex=cr[T]==cr[0];printf("crystal returns exactly after %d ticks: %s\n",T,ex?"yes":"NO");if(!ex)return 1;
 // full arrays of the pure crystal per phase: slice(t) holds cells with x+y+z+t+o even, value of time t
 auto slice=[&](int t,std::vector<W>&s,Sim&q){std::fill(s.begin(),s.end(),0);int ph=md(t,T);const auto&k=cr[ph==0&&t<0?0:ph];for(int z=0;z<N;z++)for(int y=0;y<N;y++)for(int x=0;x<N;x++)if(!((x+y+z-3*H+t+o)&1)&&k[id(x-H,y-H,z-H)])q.flip(s,x,y,z);};
 std::vector<std::vector<W>>P(T);{Sim q(N);for(int t=0;t<T;t++){P[t]=q.a;slice(t,P[t],q);}}
 auto step=[&](Sim&s,int t){s.step();const auto&d=P[md(t,T)];int w=s.w;for(int q=0;q<N;q++){memcpy(&s.a[s.id(q,0)],&d[s.id(q,0)],8*w);memcpy(&s.a[s.id(q,N-1)],&d[s.id(q,N-1)],8*w);memcpy(&s.a[s.id(0,q)],&d[s.id(0,q)],8*w);memcpy(&s.a[s.id(N-1,q)],&d[s.id(N-1,q)],8*w);}
  for(int z=0;z<N;z++)for(int y=0;y<N;y++){size_t i=s.id(y,z);s.a[i]^=(s.a[i]^d[i])&1;W h=W(1)<<63;s.a[i+w-1]^=(s.a[i+w-1]^d[i+w-1])&h;}};
 auto start=[&](int q){Sim s(N);s.a=P[0];s.b=P[T-1];if(q){auto put=[&](int x,int y,int z,int val){auto&v=((x+y+z+o)&1)?s.b:s.a;if(s.get(v,x+H,y+H,z+H)!=val)s.flip(v,x+H,y+H,z+H);};for(int x=0;x<a[0];x++)for(int y=0;y<a[1];y++)for(int z=0;z<a[2];z++)put(x,y,z,0);for(auto&p:in[2])put(p[0],p[1],p[2],1);}return s;};
 std::vector<std::vector<Sim>> ref(2);for(int q=0;q<2;q++){Sim s=start(q);ref[q].push_back(s);for(int t=1;t<=T;t++){step(s,t);ref[q].push_back(s);}printf("value %c: whole state returns after a round: %s\n","AB"[q],(s.a==ref[q][0].a&&s.b==ref[q][0].b)?"yes":"NO");}
 auto dif=[&](const Sim&s,int q,int t,int r){int n=0;const Sim&f=ref[q][md(t,T)];for(int x=-r;x<a[0]+r;x++)for(int y=-r;y<a[1]+r;y++)for(int z=-r;z<a[2]+r;z++)if(di(x,y,z)<=r){n+=s.get(s.a,x+H,y+H,z+H)!=f.get(f.a,x+H,y+H,z+H);n+=s.get(s.b,x+H,y+H,z+H)!=f.get(f.b,x+H,y+H,z+H);}return n;};
 if(!gap){for(int d=0;d<=FD;d++){int tot=0,lost=0,dirty=0;std::map<int,int>first;std::vector<int>br(R+1),nr(R+1);
  for(int q=0;q<(getenv("ONEV")?1:2);q++)for(int t0=0;t0<T;t0++)for(int x=-d;x<a[0]+d;x++)for(int y=-d;y<a[1]+d;y++)for(int z=-d;z<a[2]+d;z++)if(di(x,y,z)==d&&!((x+y+z+t0+o)&1)){Sim s=ref[q][t0];s.flip(s.a,x+H,y+H,z+H);tot++;int bad=0;for(int t=t0+1;t<=R*T;t++){step(s,t);if(t%T==0){int k=dif(s,q,t,0),n=dif(s,q,t,3);if(t>=2*T&&k){br[t/T]++;if(!bad)bad=t/T;}if(n)nr[t/T]++;}}if(bad){lost++;first[bad]++;}}
  printf("one flip at distance %d: %d cases, store wrong at some later round end: %d\n   wrong at round end 2..%d:",d,tot,lost,R);for(int r=2;r<=R;r++)printf(" %d",br[r]);printf("\n   something still changed within 3 cells:");for(int r=2;r<=R;r++)printf(" %d",nr[r]);puts("");}}
 else{int lost=0;for(int i=0;i<samp;i++){int q=rnd()&1;auto pick=[&](int t){for(;;){int x=(int)(rnd()%(a[0]+2*FD))-FD,y=(int)(rnd()%(a[1]+2*FD))-FD,z=(int)(rnd()%(a[2]+2*FD))-FD;if(di(x,y,z)<=FD&&!((x+y+z+t+o)&1))return std::array<int,3>{x,y,z};}};Sim s=start(q);int next=rnd()%T,last=-9;bool bad=false;for(int t=0;t<R*T;t++){if(t==next){auto p=pick(t);s.flip(s.a,p[0]+H,p[1]+H,p[2]+H);last=t/T;next=(last+gap)*T+rnd()%T;}step(s,t+1);if((t+1)%T==0&&(t+1)/T>=last+2&&dif(s,q,t+1,0)){bad=true;break;}}lost+=bad;}printf("repeated flips, one every %d rounds for %d rounds, distance up to %d: %d runs, store lost in %d\n",gap,R,FD,samp,lost);}
}
