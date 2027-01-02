// q=2: best min(success of part, success of complement) for guessing the COMPLETE state (p,c) of S; exact average over all random slots.
// laws: snap = all newer known; rand = random type and random value per cell; laws sampled by seed.
#include <bits/stdc++.h>
using namespace std;typedef unsigned u;
int main(int c_,char**a){int A=atoi(a[1]),B=atoi(a[2]),C=atoi(a[3]);bool tor=a[4][0]=='t',add=a[5][0]=='a';int T=atoi(a[6]);bool snap=a[7][0]=='s';int NL=atoi(a[8]);int S=c_>9?atoi(a[9]):0;int n=A*B*C;vector<vector<int>>g(n);
 auto id=[&](int x,int y,int z){return x+A*(y+B*z);};int d[6][3]={{1,0,0},{-1,0,0},{0,1,0},{0,-1,0},{0,0,1},{0,0,-1}};int D[3]={A,B,C};
 for(int z=0;z<C;z++)for(int y=0;y<B;y++)for(int x=0;x<A;x++)for(auto&e:d){int v[3]={x+e[0],y+e[1],z+e[2]};bool ok=true;for(int i=0;i<3;i++){if(D[i]==1&&v[i]!=0)ok=false;if(tor&&D[i]>1)v[i]=(v[i]+D[i])%D[i];if(v[i]<0||v[i]>=D[i])ok=false;}if(ok)g[id(x,y,z)].push_back(id(v[0],v[1],v[2]));}
 u full=(1u<<n)-1;vector<u> F(1u<<n);for(u x=0;x<=full;x++){u r=0;for(int i=0;i<n;i++){int m=0;for(int j:g[i])m+=x>>j&1;int f=add?m&1:((m+1)/3)&1;r|=(u)f<<i;}F[x]=r;}
 mt19937 rng(7);vector<double> best(T+1),mean(T+1);
 u R=1u<<(n-1);auto spread=[&](u r){return (r&((1u<<S)-1))|((r>>S)<<(S+1));};
 vector<array<int,4>> cnt(1u<<(2*n>22?22:2*n));
 for(int L=0;L<NL;L++){u ty=snap?full:rng()&full,val=rng()&full&~(1u<<S);ty&=~(1u<<S);
  vector<u> W0(R*4),W1(R*4);for(u r=0;r<R;r++)for(int s=0;s<4;s++){u x=spread(r);W0[r*4+s]=((x&ty)|(val&~ty&~(1u<<S)))|(u)(s>>1)<<S;W1[r*4+s]=((x&~ty)|(val&ty))|(u)(s&1)<<S;}
  for(int t=1;t<=T;t++){for(u i=0;i<R*4;i++){u nx=F[W1[i]]^W0[i];W0[i]=W1[i];W1[i]=nx;}
   vector<float> sc(full+1);static unordered_map<u,int> dummy;
   for(u P=1;P<full;P++){int k=__builtin_popcount(P);vector<int> pos;for(int i=0;i<n;i++)if(P>>i&1)pos.push_back(i);
     vector<array<unsigned short,4>> H;size_t sz=1u<<(2*k);
     if(sz<=(1u<<14)){H.assign(sz,{0,0,0,0});for(u i=0;i<R*4;i++){u key=0;for(int q=0;q<k;q++)key|=((W0[i]>>pos[q]&1)|((W1[i]>>pos[q]&1)<<1))<<(2*q);H[key][i&3]++;}double z=0;for(auto&h:H)z+=*max_element(h.begin(),h.end());sc[P]=z/(R*4);}
     else{static vector<pair<u,int>> v;v.resize(R*4);for(u i=0;i<R*4;i++)v[i]={(W0[i]&P)|((W1[i]&P)<<n),i&3};sort(v.begin(),v.end());double z=0;for(size_t i=0,j;i<v.size();i=j){int cn[4]={0,0,0,0};for(j=i;j<v.size()&&v[j].first==v[i].first;j++)cn[v[j].second]++;z+=*max_element(cn,cn+4);}sc[P]=z/(R*4);}}
   double b=0;for(u P=1;P<full;P++)b=max(b,(double)min(sc[P],sc[full^P]));best[t]=max(best[t],b);mean[t]+=b/NL;}}
 printf("%dx%dx%d %s %s %s laws=%d  max/mean over laws of best min(success):",A,B,C,tor?"torus":"box",add?"additive":"rounded",snap?"snapshot":"random-type",NL);for(int t=1;t<=T;t++)printf(" %.3f/%.3f",best[t],mean[t]);puts("");}
