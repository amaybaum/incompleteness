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
 // medium.cpp: every flip in one unit cell round the store (positions H-4..H+3), all ticks of a round, R rounds: how many changed cells in the end, and is the central store right at each round end from 2 on
 (void)k;(void)n;(void)gap;(void)K;(void)reps;(void)g;(void)only;clock_t c0=clock();std::vector<Sim>f{A};for(int t=1;t<T;t++){Sim q=f.back();step(q);f.push_back(q);}
 int all=0,small=0,mid=0,hurt=0,hurtsmall=0;std::vector<int>pl(L[0]*L[1]*L[2],1);
 for(int t0=0;t0<T;t0++)for(int x=-4;x<4;x++)for(int y=-4;y<4;y++)for(int z=-4;z<4;z++)if(!((x+y+z+t0+o)&1)&&(clock()-c0)/1e6<cap){Sim q=f[t0];q.flip(q.a,x+H,y+H,z+H);bool w=false;for(int t=t0+1;t<=R*T;t++){step(q);if(t%T==0&&t>=2*T)for(int X=0;X<a[0];X++)for(int Y=0;Y<a[1];Y++)for(int Z=0;Z<a[2];Z++){bool u=(X+Y+Z+o)&1;w|=q.get(u?q.b:q.a,X+H,Y+H,Z+H)!=A.get(u?A.b:A.a,X+H,Y+H,Z+H);}}
  int c=0;for(size_t i=0;i<q.a.size();i++)c+=__builtin_popcountll(q.a[i]^A.a[i])+__builtin_popcountll(q.b[i]^A.b[i]);all++;if(c<=8){small++;hurtsmall+=w;for(int d=0;d<1;d++);}else{if(c<=64)mid++;pl[id(x,y,z)]=0;}hurt+=w;}
 int cl=0;for(int v:pl)cl+=v;printf("flips %d, after %d rounds: at most 8 changed cells %d, 9 to 64: %d, more: %d; store wrong at some round end: %d (of them with at most 8 changed: %d); places whose flips stay small at every tick: %d of %d\n",all,R,small,mid,all-small-mid,hurt,hurtsmall,cl,(int)pl.size());}
