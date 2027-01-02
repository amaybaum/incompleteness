// Second program for the depth theorems: enumerates ALL contents of the octant cells that can matter (no SAT solver), recursion instead of a space array.
// usage: exh i j k par T file_of_outsides   (outsides listed over the cone |v|<=T+1, v = cell - c, x then y then z)
#include <cstdio>
#include <cstdlib>
#include <cstdint>
#include <fstream>
#include <map>
#include <array>
#include <string>
#include <vector>
using namespace std;typedef array<int,4> K;typedef uint64_t u;
int I,J,Kk,par,T;map<K,int> id;struct Node{int kind;int a;int nb[6];};vector<Node> N;map<K,int> node;vector<K> cont;map<K,int> cix;
bool in(const K&q){return q[1]<=I&&q[2]<=J&&q[3]<=Kk;}
int build(K q){auto it=node.find(q);if(it!=node.end())return it->second;Node n;if(q[0]<2){n.kind=in(q)?0:1;if(!n.kind){if(!cix.count(q)){cix[q]=cont.size();cont.push_back(q);}n.a=cix[q];}
  else n.a=-1;}else{n.kind=2;n.a=build({q[0]-2,q[1],q[2],q[3]});int m=0;for(int d=1;d<4;d++)for(int s=-1;s<2;s+=2){K r=q;r[0]--;r[d]+=s;n.nb[m++]=build(r);}}
 N.push_back(n);node[q]=N.size()-1;return N.size()-1;}
int main(int c,char**v){I=atoi(v[1]);J=atoi(v[2]);Kk=atoi(v[3]);par=atoi(v[4]);T=atoi(v[5]);vector<int> tgt;for(int t=2+par;t<=T;t+=2)tgt.push_back(build({t,0,0,0}));
 vector<K> kn(N.size());for(auto&p:node)kn[p.second]=p.first;map<array<int,3>,int> pos;for(int x=-T-1;x<=T+1;x++)for(int y=-T-1;y<=T+1;y++)for(int z=-T-1;z<=T+1;z++)if(abs(x)+abs(y)+abs(z)<=T+1){int n=pos.size();pos[{x,y,z}]=n;}
 ifstream f(v[6]);string s;vector<string> o;while(f>>s)o.push_back(s);int n=cont.size();printf("octant depth (%d,%d,%d) par %d T %d: %d relevant content cells, %zu outsides\n",I,J,Kk,par,T,n,o.size());if(n>34)return 2;
 static const u L[6]={0xAAAAAAAAAAAAAAAAull,0xCCCCCCCCCCCCCCCCull,0xF0F0F0F0F0F0F0F0ull,0xFF00FF00FF00FF00ull,0xFFFF0000FFFF0000ull,0xFFFFFFFF00000000ull};
 vector<vector<u>> ov(o.size(),vector<u>(N.size(),0));for(size_t k=0;k<o.size();k++)for(size_t i=0;i<N.size();i++)if(N[i].kind==1)ov[k][i]=o[k][pos[{kn[i][1],kn[i][2],kn[i][3]}]]=='1'?~0ull:0;
 u left=0;vector<u> w(N.size());for(u b=0;b<(1ull<<(n>6?n-6:0));b++){u al=~0ull;vector<u> ref;for(size_t k=0;k<o.size()&&al;k++){
   for(size_t i=0;i<N.size();i++){const Node&q=N[i];if(q.kind==0)w[i]=q.a<6?L[q.a]:(b>>(q.a-6)&1)?~0ull:0;else if(q.kind==1)w[i]=ov[k][i];else{u two=0,one=0,z1=0,z2=0;for(int m:q.nb){u e=w[m];two|=one&e;one|=e;z2|=z1&~e;z1|=~e;}w[i]=w[q.a]^(two&z2);}}
   if(!k)for(int t:tgt)ref.push_back(w[t]);else for(size_t t=0;t<tgt.size();t++)al&=~(w[tgt[t]]^ref[t]);}
  left+=__builtin_popcountll(al);}
 printf("contents that keep the history of c under all listed outsides: %llu of 2^%d\n",(unsigned long long)left,n);return left!=0;}
