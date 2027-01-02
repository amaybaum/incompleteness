// largest set of outside starts for which a question of cell 0 is a fact (largest independent set), all regions, all times
#include <cstdio>
#include <vector>
#include <map>
#include <bitset>
#include <cstdlib>
#include <algorithm>
#include <chrono>
using namespace std; typedef bitset<256> B; int V;vector<B> adj;int best;long nodes;bool cut;
void rec(B P,int sz){ // max clique in compatibility graph with greedy colour bound
 if(++nodes>400000){cut=1;return;} vector<int> ord,col;B Q=P;int c=0;while(Q.any()){c++;B U=Q;for(int v=U._Find_first();v<256;v=U._Find_first()){U[v]=0;Q[v]=0;U&=~adj[v];ord.push_back(v);col.push_back(c);}}
 for(int i=ord.size()-1;i>=0;i--){if(sz+col[i]<=best||cut)return;int v=ord[i];B N=P&adj[v];if(N.any())rec(N,sz+1);else if(sz+1>best)best=sz+1;P[v]=0;}}
int main(int ac,char**av){int a=atoi(av[1]),b=atoi(av[2]),q=atoi(av[3]);char rule=av[4][0];int TM=atoi(av[5]);int N=a*b;
 auto id=[&](int x,int y){return (x+a)%a+a*((y+b)%b);};vector<vector<int>>g(N);for(int x=0;x<a;x++)for(int y=0;y<b;y++)g[id(x,y)]={id(x+1,y),id(x-1,y),id(x,y+1),id(x,y-1),id(x,y),id(x,y)};
 V=1;for(int i=0;i<2*(N-1);i++)V*=q;int R=q*q;vector<vector<int>>s(V*R,vector<int>(2*N));
 for(int z=0;z<V;z++)for(int r=0;r<R;r++){int y=z;auto&S=s[z*R+r];for(int i=1;i<N;i++){S[2*i]=y%q;y/=q;S[2*i+1]=y%q;y/=q;}S[0]=r/q;S[1]=r%q;}
 auto s0=s;int M[3]={0,0,0};int w[3]={0,0,0};bool anycut=0;int t;for(t=1;t<=TM;t++){for(auto&S:s){vector<int>n(2*N);for(int i=0;i<N;i++){int u=0;for(int k:g[i])u+=S[2*k];int f=rule=='R'?(u+1)/3:u;n[2*i]=((f-S[2*i+1])%q+q)%q;n[2*i+1]=S[2*i];}S=n;}
  for(int m=0;m<1<<(N-1);m++)for(int f=0;f<3;f++){auto F=[&](int r){return f==0?r/q:f==1?r%q:r;};
   vector<B> bad(V);for(int side=0;side<2;side++){map<int,vector<pair<int,int>>> cl;for(int k=0;k<V*R;k++){int key=0;for(int i=0;i<N;i++)if((m>>i&1)==side)key=key*q*q+s[k][2*i]*q+s[k][2*i+1]+0;cl[key].push_back({k/R,F(k%R)});}
    for(auto&c:cl)for(auto&x:c.second)for(auto&y:c.second)if(x.second!=y.second)bad[x.first][y.first]=1;}
   B P;adj.assign(V,B());for(int v=0;v<V;v++)if(!bad[v][v])P[v]=1;for(int v=0;v<V;v++)if(P[v]){adj[v]=P&~bad[v];adj[v][v]=0;}
   if((int)P.count()<=M[f])continue;best=M[f];nodes=0;cut=0;rec(P,0);anycut|=cut;if(best>M[f]){M[f]=best;w[f]=t;}}
  if(s==s0)break;}
 printf("%dx%dx1 q%d %c: outside starts %d; largest set for x %d (t%d), p %d (t%d), pair %d (t%d); bounds %g %g; steps %d%s\n",a,b,q,rule,V,M[0],w[0],M[1],w[1],M[2],w[2],V/(double)q,V/(double)(q*q),t,anycut?" [search cut: lower values]":"");}
