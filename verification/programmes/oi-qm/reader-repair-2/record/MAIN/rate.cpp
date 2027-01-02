// rate.cpp N rounds gap K reps seed cap <x.sec : closed torus N^3 (nothing leaves). crystal + second pattern; one flip every gap rounds (gap 0 = a single flip in round 1)
// at a random tick and random cell within distance K of the store. A value is read by majority over the cells where the two patterns differ, at round ends.
#include "sim.h"
#include <ctime>
#include <random>
#include <algorithm>
int a[3],T,o,L[3];int md(int x,int m){x%=m;return x<0?x+m:x;}
int di(int x,int y,int z){int p[3]={x,y,z},r=0;for(int i=0;i<3;i++){if(p[i]<0)r-=p[i];if(p[i]>=a[i])r+=p[i]-a[i]+1;}return r;}
void step(Sim&s){int N=s.N,w=s.w;for(int z=0;z<N;z++)for(int y=0;y<N;y++){W*o=&s.b[s.id(y,z)];const W*c=&s.a[s.id(y,z)],*u=&s.a[s.id((y+1)%N,z)],*d=&s.a[s.id((y+N-1)%N,z)],*f=&s.a[s.id(y,(z+1)%N)],*g=&s.a[s.id(y,(z+N-1)%N)];
 for(int i=0;i<w;i++){W l=c[i]<<1|c[(i+w-1)%w]>>63,r=c[i]>>1|c[(i+1)%w]<<63;W s1=l^r^u[i],c1=(l&r)|(u[i]&(l^r)),s2=d[i]^f[i]^g[i],c2=(d[i]&f[i])|(g[i]&(d[i]^f[i]));W n0=s1^s2,k=s1&s2,n1=c1^c2^k,n2=(c1&c2)|(k&(c1^c2));o[i]^=(n1&~n2)|(n2&~n1&~n0);}}s.a.swap(s.b);}
int main(int c,char**v){int N=atoi(v[1]),R=atoi(v[2]),gap=atoi(v[3]),K=atoi(v[4]),reps=atoi(v[5]);std::mt19937 g(atoi(v[6]));double cap=atof(v[7]);int only=c>8?atoi(v[8]):-1;
 if(scanf("%d%d%d%d%d%d%d%d",a,a+1,a+2,&T,&o,L,L+1,L+2)!=8)return 1;std::vector<int>C(L[0]*L[1]*L[2]);int m,x,y,z,n,k;auto id=[&](int x,int y,int z){return (md(z,L[2])*L[1]+md(y,L[1]))*L[0]+md(x,L[0]);};
 scanf("%d",&m);while(m--){scanf("%d%d%d",&x,&y,&z);C[id(x,y,z)]=1;}int H=N/2;Sim A(N);
 for(z=0;z<N;z++)for(y=0;y<N;y++)for(x=0;x<N;x++)if(C[id(x-H,y-H,z-H)]){if((x+y+z-3*H+o)&1)A.flip(A.b,x,y,z);else A.flip(A.a,x,y,z);}
 {Sim s=A;for(int t=0;t<T;t++)step(s);if(s.a!=A.a||s.b!=A.b){puts("crystal does not return");return 1;}}
 std::vector<std::array<int,3>>cl;for(x=-K;x<a[0]+K;x++)for(y=-K;y<a[1]+K;y++)for(z=-K;z<a[2]+K;z++)if(di(x,y,z)<=K)cl.push_back({x,y,z});
 scanf("%d",&k);clock_t c0=clock();struct Re{double sc;int i,n;double la,lb,fa,fb;};std::vector<Re>out;
 for(int i=0;i<k&&(clock()-c0)/1e6<cap;i++){scanf("%d",&n);std::vector<std::array<int,3>>S(n);for(auto&p:S)scanf("%d%d%d",&p[0],&p[1],&p[2]);if(only>=0&&i!=only)continue;Sim B=A;auto at=[&](std::array<int,3>p){return ((p[0]+p[1]+p[2]+o)&1);};for(auto&p:S)B.flip(at(p)?B.b:B.a,p[0]+H,p[1]+H,p[2]+H);
  {Sim s=B;for(int t=0;t<T;t++)step(s);if(s.a!=B.a||s.b!=B.b){puts("PROGRAM ERROR: pattern does not return");return 1;}}
  double life[2]={0,0},fr[2]={0,0};
  for(int q=0;q<2;q++)for(int r=0;r<reps;r++){const Sim&ref=q?B:A;Sim s=ref;int alive=R;double f=0;for(int rd=0;rd<R;rd++){int tf=(gap?rd%gap==0:rd==0)?int(g()%T):-1;for(int t=0;t<T;t++){if(t==tf){std::array<int,3>p;do p=cl[g()%cl.size()];while((p[0]+p[1]+p[2]+t+o)&1);s.flip(s.a,p[0]+H,p[1]+H,p[2]+H);}step(s);}
     int e=0;for(auto&p:S){auto&u=at(p)?s.b:s.a;auto&w=at(p)?ref.b:ref.a;e+=s.get(u,p[0]+H,p[1]+H,p[2]+H)!=ref.get(w,p[0]+H,p[1]+H,p[2]+H);}f=double(e)/n;if(2*e>=n&&rd>0){alive=rd;break;}}
    life[q]+=alive;fr[q]+=f;}
  out.push_back({std::min(life[0],life[1])/reps,i,n,life[0]/reps,life[1]/reps,fr[0]/reps,fr[1]/reps});}
 std::sort(out.begin(),out.end(),[](const Re&p,const Re&q){return p.sc>q.sc;});printf("N %d rounds %d gap %d K %d reps %d: patterns %d; best (index size | mean rounds until majority wrong A, B | last wrong share A, B)\n",N,R,gap,K,reps,(int)out.size());
 for(int i=0;i<(int)out.size()&&i<4;i++)printf("  %d %d | %.1f %.1f | %.3f %.3f\n",out[i].i,out[i].n,out[i].la,out[i].lb,out[i].fa,out[i].fb);}
