// V4: own simulator of U1's bundle, from the raw rounded rule  new = (R(sum of six) - old) mod 2, R(m)=floor((m+1)/3).
// 512 independent worlds in one AVX-512 word. Only cells that can deviate are carried ("live"); the others are the prepared background
// (that this is exact is tested in the raw 3-D program raw3d.py). Lanes: M cells beyond each end, then outflow (mark handed on by one cell per tick).
#include <immintrin.h>
#include <cstdio>
#include <cstdlib>
#include <cmath>
#include <vector>
#include <string>
#include <fstream>
#include <sstream>
#include <random>
#include <algorithm>
#include <map>
#include <array>
#include <tuple>
using namespace std; typedef unsigned long long U; typedef __m512i V;
struct BG{int Q,h;vector<string>g,l;};
static BG rd(const char*f){ifstream s(f);string w,G,L;BG b;s>>w>>b.Q>>b.h>>G>>L;auto c=[](string&S){vector<string>r;stringstream q(S);string e;while(getline(q,e,'/'))r.push_back(e);return r;};b.g=c(G);b.l=c(L);if((int)b.g.size()!=b.h+2||(int)b.l.size()!=b.h+2){puts("bad file");exit(1);}return b;}
struct Dev{int Q,h,M,N,n;vector<int>nb;vector<char>g,dev;vector<array<int,3>>c;vector<pair<int,int>>end;vector<int>noisy;V*o,*w;long t;
 Dev(BG&b,int M_,int lanesNoisy=0){Q=b.Q;h=b.h;M=M_;auto lay=[&](int z){return z<0?0:z>=h?h+1:z+1;};map<tuple<int,int,int>,int>id;
  for(int z=-M;z<h+M;z++)for(int x=0;x<Q;x++)for(int y=0;y<Q;y++)if(b.l[lay(z)][x*Q+y]=='1'){id[{x,y,z}]=c.size();c.push_back({x,y,z});}
  N=c.size();n=0;for(int i=0;i<N;i++){auto[x,y,z]=c[i];g.push_back(b.g[lay(z)][x*Q+y]-'0');bool D=z>=0&&z<h;dev.push_back(D);n+=D;if(D||lanesNoisy)noisy.push_back(i);
   int s[6][3]={{1,0,0},{-1,0,0},{0,1,0},{0,-1,0},{0,0,1},{0,0,-1}};for(auto&e:s){int X=(x+e[0]+Q)%Q,Y=(y+e[1]+Q)%Q,Z=z+e[2];auto k=id.find({X,Y,Z});nb.push_back(k!=id.end()?k->second:N+(b.g[lay(Z)][X*Q+Y]-'0'));}
   if(z==-M)end.push_back({i,id.at({x,y,z+1})});if(z==h+M-1)end.push_back({i,id.at({x,y,z-1})});}
  o=(V*)aligned_alloc(64,64*(N+2));w=(V*)aligned_alloc(64,64*(N+2));}
 static V all(int b){return _mm512_set1_epi64(b?-1:0);} static int ph(long t){return (t>>1)&1;}
 void clean(){t=1;for(int i=0;i<N;i++){o[i]=all(g[i]^ph(0));w[i]=all(g[i]^ph(1));}}
 V mw(int i){return _mm512_xor_si512(w[i],all(g[i]^ph(t)));} V mo(int i){return _mm512_xor_si512(o[i],all(g[i]^ph(t-1)));}
 vector<V>hand;
 void step(){hand.resize(end.size());for(size_t k=0;k<end.size();k++)hand[k]=mw(end[k].second);w[N]=all(ph(t));w[N+1]=all(1^ph(t));const int*q=nb.data();
  for(int i=0;i<N;i++,q+=6){V a=w[q[0]],b=w[q[1]],c=w[q[2]],d=w[q[3]],e=w[q[4]],f=w[q[5]];
   V s=_mm512_ternarylogic_epi64(a,b,c,0x96),p=_mm512_ternarylogic_epi64(a,b,c,0xE8),r=_mm512_ternarylogic_epi64(d,e,f,0x96),u=_mm512_ternarylogic_epi64(d,e,f,0xE8);
   V one=_mm512_xor_si512(s,r),k=_mm512_and_si512(s,r),two=_mm512_ternarylogic_epi64(p,u,k,0x96),four=_mm512_ternarylogic_epi64(p,u,k,0xE8);
   // sum = one+2 two+4 four; R odd iff sum in {2,3,4}: (two & !four) | (four & !two & !one)
   V odd=_mm512_or_si512(_mm512_andnot_si512(four,two),_mm512_andnot_si512(_mm512_or_si512(two,one),four));o[i]=_mm512_xor_si512(o[i],odd);}
  t++;for(size_t k=0;k<end.size();k++)o[end[k].first]=_mm512_xor_si512(hand[k],all(g[end[k].first]^ph(t)));swap(o,w);}
 void flip(V*a,int i,int k){((U*)&a[i])[k>>6]^=1ULL<<(k&63);}
 void count(vector<int>&r){r.assign(512,0);V p[14];for(auto&x:p)x=_mm512_setzero_si512();auto add=[&](V c){for(int j=0;j<14;j++){V y=_mm512_and_si512(p[j],c);p[j]=_mm512_xor_si512(p[j],c);c=y;}};
  for(int i=0;i<N;i++)if(dev[i]){add(mw(i));add(mo(i));}for(int j=0;j<14;j++)for(int k=0;k<512;k++)r[k]+=(((U*)&p[j])[k>>6]>>(k&63)&1)<<j;}
};
struct Noise{double p,lq,next;mt19937_64 r;Noise(double p,U s):p(p),r(s){lq=p>0?log1p(-p):0;next=p>0?gap():1e300;}double gap(){return floor(log(1-(r()>>11)*0x1p-53)/lq);}
 void hit(Dev&D){double L=512.*D.noisy.size();while(next<L){U q=(U)next;D.flip(D.w,D.noisy[q>>9],q&511);next+=1+gap();}next-=L;}};
