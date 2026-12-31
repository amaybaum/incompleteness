// q=3 rounded rule in full Z^3: a row of n cells under (H), everything else quiet and known at the start (the row is not closed for q=3). Parts = all cells with x<=m / x>m, and {S} / rest.
#include <bits/stdc++.h>
using namespace std;typedef unsigned char B;
int main(int c_,char**a){int n=atoi(a[1]),S=atoi(a[2]),T=atoi(a[3]);int M=T+1,X=n+2*M,W=2*M+1,N=X*W*W;auto id=[&](int x,int y,int z){return x+M+X*((y+M)+W*(z+M));};
 long laws=1,nr=1;for(int i=1;i<n;i++)laws*=6,nr*=3;int L=9*nr;vector<unsigned long long>h(N);mt19937_64 rng(3);for(auto&x:h)x=rng()|1;vector<unsigned long long>h2(N);for(auto&x:h2)x=rng()|1;
 int RR[13];for(int m=0;m<13;m++)RR[m]=((m+1)/3)%3;long nc=0,ff=0;map<int,long> cc;string ex;
 vector<int> lines_a={1,1,1,0},lines_b={0,1,2,1};
 vector<B>P(N),C(N),Q(N);
 for(long l0=0;l0<laws;l0++){vector<int>ty(n),va(n);long l=l0;for(int i=0;i<n;i++)if(i!=S){ty[i]=l%6/3;va[i]=l%6%3;l/=6;}
  int np=n;/*cuts m=0..n-2, and {S}*/vector<vector<array<unsigned long long,2>>> key(T*np,vector<array<unsigned long long,2>>(L));
  for(int st=0;st<L;st++){fill(P.begin(),P.end(),0);fill(C.begin(),C.end(),0);int r=st/9;for(int i=0;i<n;i++){int j=id(i,0,0);if(i==S){P[j]=st%9/3;C[j]=st%3;}else{int x=r%3;r/=3;if(ty[i])C[j]=va[i],P[j]=x;else P[j]=va[i],C[j]=x;}}
   for(int t=1;t<=T;t++){for(int z=-t;z<=t;z++)for(int y=-t;y<=t;y++)for(int x=-t;x<n+t;x++){int i=id(x,y,z);Q[i]=0;if(abs(y)+abs(z)>t)continue;int m=C[i-1]+C[i+1]+(C[i-X]+C[i+X])+(C[i-X*W]+C[i+X*W]);Q[i]=(RR[m]+3-P[i])%3;}
     P.swap(C);C.swap(Q);
     vector<unsigned long long> col(X);unsigned long long s0=P[id(S,0,0)]*h[id(S,0,0)]+C[id(S,0,0)]*h2[id(S,0,0)];
     for(int z=-t;z<=t;z++)for(int y=-t;y<=t;y++)for(int x=-t;x<n+t;x++){int i=id(x,y,z);col[x+M]+=P[i]*h[i]+C[i]*h2[i];}
     unsigned long long tot=0,run=0;for(auto v:col)tot+=v;for(int x=0;x<M;x++)run+=col[x];for(int m=0;m<n-1;m++){run+=col[m+M];key[(t-1)*np+m][st]={run,tot-run};}key[(t-1)*np+n-1][st]={s0,tot-s0};}}
  for(int t=1;t<=T;t++)for(int m=0;m<np;m++){vector<int> lb[2];for(int s=0;s<2;s++){vector<pair<unsigned long long,int>>v(L);for(int i=0;i<L;i++)v[i]={key[(t-1)*np+m][i][s],i%9};sort(v.begin(),v.end());vector<int>lab(9);iota(lab.begin(),lab.end(),0);for(int i=1;i<L;i++)if(v[i].first==v[i-1].first&&lab[v[i].second]!=lab[v[i-1].second]){int x=lab[v[i].second],y=lab[v[i-1].second];for(int&z:lab)if(z==x)z=y;}lb[s]=lab;}
    auto k=[&](vector<int>&l){return(int)set<int>(l.begin(),l.end()).size();};int ka=k(lb[0]),kb=k(lb[1]);cc[max(ka,kb)*10+min(ka,kb)]++;if(ka==9&&kb==9)ff++;
    auto det=[&](vector<int>&l,int q){for(int s=0;s<9;s++)for(int r=0;r<s;r++)if(l[s]==l[r]&&((lines_a[q]*(s/3)+lines_b[q]*(s%3))-(lines_a[q]*(r/3)+lines_b[q]*(r%3)))%3)return false;return true;};
    bool z=false;int qa=0,qb=0;for(int i=0;i<4;i++)for(int j=0;j<4;j++)if(i!=j&&!z&&det(lb[0],i)&&det(lb[1],j))z=true,qa=i,qb=j;
    if(z){nc++;if(ex.empty()){ex="t="+to_string(t)+(m==n-1?" {S}/rest":" cut after x="+to_string(m))+" law";for(int i=0;i<n;i++)ex+=i==S?" S":string(ty[i]?" c=":" p=")+to_string(va[i]);ex+=" lines "+to_string(qa)+","+to_string(qb)+" (0:p 1:p+c 2:p+2c 3:c)";}}}
 }
 printf("q=3 Z^3 row n=%d S=%d T=%d laws=%ld noncommuting %ld full/full %ld %s\n  classes:",n,S,T,laws,nc,ff,ex.c_str());for(auto&x:cc)printf(" (%d,%d):%ld",x.first/10,x.first%10,x.second);puts("");}
