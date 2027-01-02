// q=2 rods: cross-section a x b, infinite along z, flat 0 outside (proved confined).  All backgrounds of z-period pz.
// Every one-cell flip is followed for T ticks; classify: static (stays), glider (bounded size, moves), growing.
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <set>
#include <map>
#include <string>
#include <algorithm>
using namespace std;typedef unsigned long long u;
int a,b,pz,n;int R2(int s){return ((s+1)/3)&1;}
vector<vector<int>>N;
int main(int c,char**v){a=atoi(v[1]);b=atoi(v[2]);pz=atoi(v[3]);int T=atoi(v[4]);n=a*b;N.resize(n);
 for(int x=0;x<a;x++)for(int y=0;y<b;y++){int i=x*b+y;if(x)N[i].push_back(i-b);if(x<a-1)N[i].push_back(i+b);if(y)N[i].push_back(i-1);if(y<b-1)N[i].push_back(i+1);}
 int bits=2*n*pz;if(bits>24)return 1;vector<char>seen(1ull<<bits,0);long orb=0;map<string,long>cl;int printed=0;
 int L=2*T+2*pz+8;L+=(pz-L%pz)%pz;int mid=(L/2/pz)*pz;
 auto stepf=[&](vector<char>&A,vector<char>&B,int L){for(int z=0;z<L;z++){int zp=z+1<L?z+1:0,zm=z?z-1:L-1;for(int i=0;i<n;i++){int s=A[zp*n+i]+A[zm*n+i];for(int j:N[i])s+=A[z*n+j];B[z*n+i]^=R2(s);}}swap(A,B);};
 for(u st=0;st<(1ull<<bits);st++){if(seen[st])continue;
  // orbit
  vector<char>A(n*pz),B(n*pz);auto dec=[&](u s){for(int i=0;i<n*pz;i++){A[i]=s>>i&1;B[i]=s>>(i+n*pz)&1;}};auto enc=[&](){u s=0;for(int i=0;i<n*pz;i++){s|=(u)A[i]<<i;s|=(u)B[i]<<(i+n*pz);}return s;};
  dec(st);vector<u>o;u s=st;do{o.push_back(s);seen[s]=1;stepf(A,B,pz);s=enc();}while(s!=st);
  orb++;int per=o.size();
  for(int k=0;k<per&&k<64;k++){for(int e=0;e<n*pz;e++){dec(o[k]);vector<char>P(L*n),Q(L*n),P2,Q2;for(int z=0;z<L;z++)for(int i=0;i<n;i++){P[z*n+i]=A[(z%pz)*n+i];Q[z*n+i]=B[(z%pz)*n+i];}
    P2=P;Q2=Q;int z0=mid+e/n;P2[z0*n+e%n]^=1;int lo=0,hi=0,mx=0,cnt=0;
    for(int t=1;t<=T;t++){stepf(P,Q,L);stepf(P2,Q2,L);lo=1e9;hi=-1e9;cnt=0;for(int z=0;z<L;z++)for(int i=0;i<n;i++)if(P[z*n+i]!=P2[z*n+i]||Q[z*n+i]!=Q2[z*n+i]){lo=min(lo,z-z0);hi=max(hi,z-z0);cnt++;}mx=max(mx,hi-lo+1);}
    string t; if(max(-lo,hi)<=6)t="static";else if(hi-lo<=8)t="GLIDER";else if(cnt<=n*8)t="split/pair";else t="growing";
    cl[t]++; if((t=="GLIDER"||t=="split/pair")&&printed<12){printed++;printf("%s orbit period %d phase-state %llu flip cell %d z%d: after %d ticks lo %d hi %d changed %d\n",t.c_str(),per,o[k],e%n,e/n,T,lo,hi,cnt);}
  }}}
 printf("rod %dx%d pz=%d: orbits %ld;",a,b,pz,orb);for(auto&k:cl)printf(" %s %ld",k.first.c_str(),k.second);puts("");}
