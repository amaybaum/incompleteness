// raw rule on a prepared background g; only live cells are simulated, all others carry the exact background value.
#include <cstdio>
#include <cstdlib>
#include <cstdint>
#include <cmath>
#include <vector>
#include <string>
#include <cstring>
#include <algorithm>
#include <iostream>
#include <sstream>
#include <map>
typedef uint64_t u;
static int WALL=0;
struct Rng{u s;u operator()(){u z=(s+=0x9e3779b97f4a7c15ULL);z=(z^(z>>30))*0xbf58476d1ce4e5b9ULL;z=(z^(z>>27))*0x94d049bb133111ebULL;return z^(z>>31);}double f(){return ((*this)()>>11)*0x1p-53;}};
static const int SX[6]={0,1,1,0,1,1};
struct BG{int P,h;std::vector<std::string>g,l;
 int G(int x,int y,int z){x%=P;y%=P;int k=z<0?0:z>=h?h+1:z+1;return g[k][x*P+y]-48;}
 int L(int x,int y,int z){x%=P;y%=P;int k=z<0?0:z>=h?h+1:z+1;return l[k][x*P+y]-48;}
 bool read(std::istream&in){std::string s;while(std::getline(in,s))if(s.rfind("BG",0)==0){std::stringstream q(s);std::string a,b,c,G_,L_;q>>a>>P>>h>>G_>>L_;g.clear();l.clear();auto sp=[](std::string t){std::vector<std::string>r;std::stringstream k(t);std::string e;while(std::getline(k,e,'/'))r.push_back(e);return r;};g=sp(G_);l=sp(L_);return true;}return false;}};
struct Net{int n,m;std::vector<int>nb,typ,in; // nb: 6 per cell; index n = value 0+phase, n+1 = complement
 std::vector<int>gb;std::vector<std::array<int,2>>load;std::vector<u>A,B;std::vector<int>noisy;double logq,next,p;Rng r;long t;std::vector<std::array<int,3>>pos;
 // K x K unit cells torus; window [x0,x1) of unit cells noisy
 void init(BG&b,int K,int M,double pf,u seed,int w0=0,int w1=1000){int Q=b.P*K,lo=-M,hi=b.h-1+M;std::map<std::array<int,3>,int>id;pos.clear();for(int x=0;x<Q;x++)for(int y=0;y<Q;y++)for(int z=lo;z<=hi;z++)if(b.L(x,y,z)){id[{x,y,z}]=pos.size();pos.push_back({x,y,z});}
  n=pos.size();nb.assign(6*n,0);gb.assign(n,0);load.clear();noisy.clear();for(int i=0;i<n;i++){auto[x,y,z]=pos[i];gb[i]=b.G(x,y,z);
   int N[6][3]={{(x+1)%Q,y,z},{(x+Q-1)%Q,y,z},{x,(y+1)%Q,z},{x,(y+Q-1)%Q,z},{x,y,z+1},{x,y,z-1}};
   for(int k=0;k<6;k++){auto it=id.find({N[k][0],N[k][1],N[k][2]});nb[6*i+k]=it!=id.end()?it->second:n+b.G(N[k][0],N[k][1],N[k][2]);}
   if(z==lo)load.push_back({i,id[{x,y,z+1}]});if(z==hi)load.push_back({i,id[{x,y,z-1}]});
   if(z>=0&&z<b.h){int a=x/b.P,c=y/b.P;if(a>=w0&&a<w1&&c>=w0&&c<w1)noisy.push_back(i);}}
  A.assign(n+2,0);B=A;t=1;for(int i=0;i<n;i++)A[i]=B[i]=gb[i]?~0ULL:0;p=pf;r.s=seed;logq=p>0?log1p(-p):0;next=p>0?floor(log(1-r.f())/logq):1e300;}
 u ph(long s){return ((s/2)&1)?~0ULL:0;}
 u mark(int i){return B[i]^ph(t)^(gb[i]?~0ULL:0);} // t = tick of B
 u markA(int i){return A[i]^ph(t-1)^(gb[i]?~0ULL:0);}
 std::vector<u>gh;
 void step(){gh.resize(load.size());for(size_t k=0;k<load.size();k++)gh[k]=WALL?0:mark(load[k][1]);B[n]=ph(t);B[n+1]=~ph(t);
  const u*b=B.data();for(int i=0;i<n;i++){const int*q=&nb[6*i];u v0=b[q[0]],v1=b[q[1]],v2=b[q[2]],v3=b[q[3]],v4=b[q[4]],v5=b[q[5]];
   u x=v0^v1,s=x^v2,c=(v0&v1)|(x&v2);u y=v3^v4,s_=y^v5,c_=(v3&v4)|(y&v5);u s0=s^s_,k=s&s_;u w=c^c_,s1=w^k,s2=(c&c_)|(w&k);
   A[i]^=(s1&~s2)|(s2&~s1&~s0);}
  t++;for(size_t k=0;k<load.size();k++)A[load[k][0]]=gh[k]^ph(t)^(gb[load[k][0]]?~0ULL:0);
  std::swap(A,B);
  if(p>0){double N=64.0*noisy.size();while(next<N){u q=(u)next;B[noisy[q>>6]]^=1ULL<<(q&63);next+=1+floor(log(1-r.f())/logq);}next-=N;}}
 void fill(u seed){Rng q{seed};for(int i:noisy){A[i]=q();B[i]=q();}}
 void count(int*o){memset(o,0,256);for(int i:noisy)for(u v:{mark(i),markA(i)})while(v){o[__builtin_ctzll(v)]++;v&=v-1;}}
};
