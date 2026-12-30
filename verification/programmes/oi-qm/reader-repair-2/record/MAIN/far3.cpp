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
int main(int c,char**v){int N=atoi(v[1]),R=atoi(v[2]),gap=atoi(v[3]),K=atoi(v[4]),reps=atoi(v[5]);std::mt19937 g(atoi(v[6]));double cap=atof(v[7]);
 if(scanf("%d%d%d%d%d%d%d%d",a,a+1,a+2,&T,&o,L,L+1,L+2)!=8)return 1;std::vector<int>C(L[0]*L[1]*L[2]);int m,x,y,z,n,k;auto id=[&](int x,int y,int z){return (md(z,L[2])*L[1]+md(y,L[1]))*L[0]+md(x,L[0]);};
 scanf("%d",&m);while(m--){scanf("%d%d%d",&x,&y,&z);C[id(x,y,z)]=1;}int H=N/2;Sim A(N);
 for(z=0;z<N;z++)for(y=0;y<N;y++)for(x=0;x<N;x++)if(C[id(x-H,y-H,z-H)]){if((x+y+z-3*H+o)&1)A.flip(A.b,x,y,z);else A.flip(A.a,x,y,z);}
 {Sim s=A;for(int t=0;t<T;t++)step(s);if(s.a!=A.a||s.b!=A.b){puts("crystal does not return");return 1;}}
 std::vector<std::array<int,3>>cl;for(x=-K;x<a[0]+K;x++)for(y=-K;y<a[1]+K;y++)for(z=-K;z<a[2]+K;z++)if(di(x,y,z)<=K)cl.push_back({x,y,z});
 // far.cpp: crystal alone, every single flip within distance K, share of cells changed in shells round the store
 (void)reps;(void)gap;(void)g;scanf("%d",&k);Sim A0=A;clock_t c0=clock();for(int q=0;q<k;q++){scanf("%d",&n);A=A0;std::vector<std::array<int,3>>S(n);for(auto&p:S){scanf("%d%d%d",&p[0],&p[1],&p[2]);if((p[0]+p[1]+p[2]+o)&1)A.flip(A.b,p[0]+H,p[1]+H,p[2]+H);else A.flip(A.a,p[0]+H,p[1]+H,p[2]+H);}{Sim s=A;for(int t=0;t<T;t++)step(s);if(s.a!=A.a||s.b!=A.b){puts("PROGRAM ERROR value does not return");return 1;}}printf("value %d: ",q);int cases=0,ever=0;std::fill(wr.begin(),wr.end(),0);for(auto&q0:sh)q0={0,0,0,0};f.assign(1,A);for(int t=1;t<T;t++){Sim s=f.back();step(s);f.push_back(s);}std::vector<int>wr(R+1);std::vector<std::array<double,4>>sh(R+1);std::vector<Sim>f{A};for(int t=1;t<T;t++){Sim s=f.back();step(s);f.push_back(s);}
 for(int t0=0;t0<T;t0++)for(auto&p:cl)if(!((p[0]+p[1]+p[2]+t0+o)&1)&&(clock()-c0)/1e6<cap){Sim s=f[t0];s.flip(s.a,p[0]+H,p[1]+H,p[2]+H);cases++;bool bad=false;for(int t=t0+1;t<=R*T;t++){step(s);if(t%T)continue;int r=t/T;int cnt[4]={0,0,0,0},tot[4]={0,0,0,0};bool w=false;
   for(int x=-12;x<a[0]+12;x++)for(int y=-12;y<a[1]+12;y++)for(int z=-12;z<a[2]+12;z++){int d=di(x,y,z);if(d>12)continue;bool u=(x+y+z+o)&1;bool df=s.get(u?s.b:s.a,x+H,y+H,z+H)!=A.get(u?A.b:A.a,x+H,y+H,z+H);int b=d==0?0:d<=3?1:d<=7?2:3;tot[b]++;cnt[b]+=df;if(!d&&df)w=true;}
   for(int b=0;b<4;b++)sh[r][b]+=double(cnt[b])/tot[b];if(r>=2&&w){wr[r]++;bad=true;}}ever+=bad;}
 printf("N %d, %d flips within distance %d, store ever wrong after %d of them\n round: wrong stores | share changed in store, distance 1-3, 4-7, 8-12\n",N,cases,K,ever);for(int r:{1,2,3,5,8,12,16,20,25,30,40,50})if(r<=R)printf("  %d: %d | %.3f %.3f %.3f %.3f\n",r,wr[r],sh[r][0]/cases,sh[r][1]/cases,sh[r][2]/cases,sh[r][3]/cases);}}
