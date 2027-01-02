// "snapshot" law: ALL newer slots known (chosen), ALL older slots uniform.  Does the world without cell S determine any non-constant function of (p,c) of S?
// (needed for any broadcast, since one of two disjoint parts misses S).  q=2. exact enumeration of older slices, all known slices.
#include <bits/stdc++.h>
using namespace std;typedef unsigned u;
int main(int c_,char**a){int A=atoi(a[1]),B=atoi(a[2]),C=atoi(a[3]);bool tor=a[4][0]=='t',add=a[5][0]=='a';int T=atoi(a[6]);int S=c_>7?atoi(a[7]):0;int n=A*B*C;vector<vector<int>>g(n);
 auto id=[&](int x,int y,int z){return x+A*(y+B*z);};int d[6][3]={{1,0,0},{-1,0,0},{0,1,0},{0,-1,0},{0,0,1},{0,0,-1}};int D[3]={A,B,C};
 for(int z=0;z<C;z++)for(int y=0;y<B;y++)for(int x=0;x<A;x++)for(auto&e:d){int v[3]={x+e[0],y+e[1],z+e[2]};bool ok=true;for(int i=0;i<3;i++){if(D[i]==1&&v[i]!=0)ok=false;if(tor&&D[i]>1)v[i]=(v[i]+D[i])%D[i];if(v[i]<0||v[i]>=D[i])ok=false;}if(ok)g[id(x,y,z)].push_back(id(v[0],v[1],v[2]));}
 vector<u> F(1u<<n);for(u x=0;x<(1u<<n);x++){u r=0;for(int i=0;i<n;i++){int m=0;for(int j:g[i])m+=x>>j&1;int f=add?m&1:((m+1)/3)&1;r|=(u)f<<i;}F[x]=r;}
 u full=(1u<<n)-1,rest=full&~(1u<<S);vector<long> hit(T+1),hc(T+1),hp(T+1);long laws=0;vector<double> best(T+1);
 vector<array<unsigned short,4>> tab;unordered_map<unsigned long long,array<int,4>> M;
 for(u k=0;k<(1u<<n);k++){if(k>>S&1)continue;laws++;
  vector<array<u,2>> w; for(u p=0;p<(1u<<n);p++)for(int c=0;c<2;c++)w.push_back({p,k|(u)c<<S});
  vector<int> lab0(w.size());for(size_t i=0;i<w.size();i++)lab0[i]=((w[i][0]>>S&1)<<1)|(w[i][1]>>S&1);
  for(int t=1;t<=T;t++){vector<pair<unsigned long long,int>> v(w.size());for(size_t i=0;i<w.size();i++){u nx=F[w[i][1]]^w[i][0];w[i]={w[i][1],nx};v[i]={((unsigned long long)(w[i][0]&rest)<<32)|(nx&rest),lab0[i]};}
   sort(v.begin(),v.end());int lab[4]={0,1,2,3};double sc=0;for(size_t i=0,j;i<v.size();i=j){int cn[4]={0,0,0,0};for(j=i;j<v.size()&&v[j].first==v[i].first;j++)cn[v[j].second]++;sc+=*max_element(cn,cn+4);
     int f=-1;for(int s=0;s<4;s++)if(cn[s]){if(f<0)f=lab[s];else{int x=lab[s];for(int&z:lab)if(z==x)z=f;}}}
   best[t]=max(best[t],sc/v.size());if(!(lab[0]==lab[1]&&lab[1]==lab[2]&&lab[2]==lab[3]))hit[t]++;}}
 printf("%dx%dx%d %s %s S=%d laws=%ld; laws where world minus S fixes something, by tick:",A,B,C,tor?"torus":"box",add?"additive":"rounded",S,laws);for(int t=1;t<=T;t++)printf(" %ld",hit[t]);printf("\n    best mean success for (p,c) without S:");for(int t=1;t<=T;t++)printf(" %.3f",best[t]);puts("");}
