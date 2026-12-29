// One live arm against a blank wall. Own implementation, written from the rule's description.
// slices s0 (next to the wall), s1 ; the output cube (square 4) lies between s0 and s1; s2 is the drive: any mask, every tick.
#include <bits/stdc++.h>
using namespace std; typedef uint32_t u;
u U[65536],V[65536],E[512];             // diagonals (00,11) and (01,10) of the nine squares, bit 3y+z
u F(u a,u b){return (U[a]&V[b])|(V[a]&U[b]);}
int main(){
 for(u m=0;m<65536;m++)for(int y=0;y<3;y++)for(int z=0;z<3;z++){auto g=[&](int a,int b){return m>>(4*a+b)&1;};
   if(g(y,z)&&g(y+1,z+1))U[m]|=1u<<(3*y+z); if(g(y,z+1)&&g(y+1,z))V[m]|=1u<<(3*y+z);}
 for(u q=0;q<512;q++)for(int y=0;y<3;y++)for(int z=0;z<3;z++)if(q>>(3*y+z)&1)E[q]^=(0x33u<<(4*y+z));
 set<u> sg;for(u m=0;m<65536;m++)sg.insert(U[m]<<9|V[m]); vector<u> S(sg.begin(),sg.end());printf("signatures %zu\n",S.size());
 vector<vector<u>> R(512);for(u q=0;q<512;q++){bitset<512> b;u e=E[q];for(u s:S)b[(U[e]&(s&511))|(V[e]&(s>>9))]=1;for(int i=0;i<512;i++)if(b[i])R[q].push_back(i);}
 // node n=(a,c): s0=E[a], s1=E[c]; next a'=F(s0,s1), k in R[c], c'=a'^k
 int N=1<<18; vector<int> A(N);for(int n=0;n<N;n++)A[n]=F(E[n>>9],E[n&511]);
 // k=1 test: s0 driven directly
 // prune to nodes lying on infinite paths both ways, then SCC (iterative Tarjan)
 vector<int> idx(N,-1),low(N),comp(N,-1);vector<char> on(N);vector<int> st;int t=0,nc=0;vector<int> sz;
 auto succ=[&](int n,size_t i){int a=A[n];return a<<9|(a^R[n&511][i]);};
 for(int r=0;r<N;r++)if(idx[r]<0){vector<pair<int,size_t>> cs{{r,0}};idx[r]=low[r]=t++;st.push_back(r);on[r]=1;
  while(!cs.empty()){int n=cs.back().first;size_t&i=cs.back().second;if(i<R[n&511].size()){int m=succ(n,i++);if(idx[m]<0){idx[m]=low[m]=t++;st.push_back(m);on[m]=1;cs.push_back({m,0});}else if(on[m])low[n]=min(low[n],idx[m]);}
   else{cs.pop_back();if(!cs.empty())low[cs.back().first]=min(low[cs.back().first],low[n]);if(low[n]==idx[n]){int c=0,m;do{m=st.back();st.pop_back();on[m]=0;comp[m]=nc;c++;}while(m!=n);sz.push_back(c);nc++;}}}}
 map<int,array<long,4>> info;for(int n=0;n<N;n++){int c=comp[n];bool loop=false;for(size_t i=0;i<R[n&511].size();i++)if(comp[succ(n,i)]==c){loop=true;break;}
   if(loop){auto&x=info[c];x[0]++;x[1+((A[n]>>4)&1)]++;}}
 for(auto&p:info)printf("component size %ld output silent %ld firing %ld\n",p.second[0],p.second[1],p.second[2]);
}
