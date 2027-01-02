// marks on stripes, columns G (closed set), 64 worlds, noise on heights [0,H), clean reacting margins, wipe of outgoing stuff
#include <cstdio>
#include <cstdlib>
#include <cstdint>
#include <cmath>
#include <vector>
#include <cstring>
#include <algorithm>
typedef uint64_t u;
struct Rng{u s;u operator()(){u z=(s+=0x9e3779b97f4a7c15ULL);z=(z^(z>>30))*0xbf58476d1ce4e5b9ULL;z=(z^(z>>27))*0x94d049bb133111ebULL;return z^(z>>31);}double f(){return ((*this)()>>11)*0x1p-53;}};
struct W{int C,H,M,Z;std::vector<std::vector<int>>nb;std::vector<u>A,B;double logq;double next;Rng r;double p;
 u&a(int c,int z){return A[c*(Z)+z];}u&b(int c,int z){return B[c*Z+z];}
 void init(std::vector<std::pair<int,int>>G,int H_,int M_,double pf,u seed){C=G.size();H=H_;M=M_;Z=H+2*M;nb.assign(C,{});for(int i=0;i<C;i++)for(int j=0;j<C;j++)if(abs(G[i].first-G[j].first)+abs(G[i].second-G[j].second)==1)nb[i].push_back(j);
  A.assign(C*Z,0);B=A;p=pf;r.s=seed;logq=p>0?log1p(-p):0;next=p>0?floor(log(1-r.f())/logq):1e300;}
 void step(){for(int c=0;c<C;c++){u*a_=&A[c*Z],*b_=&B[c*Z];
   const u*n[4]={0,0,0,0};int k=0;for(int j:nb[c])n[k++]=&B[j*Z];
   for(int z=1;z<Z-1;z++){u x=b_[z-1],y=b_[z+1];u n1=x|y,n2=x&y; // vertical>=1,>=2
     u s1=0,s2=0,s3=0,s4=0;for(int i=0;i<k;i++){u v=n[i][z];s4|=s3&v;s3|=s2&v;s2|=s1&v;s1|=v;}
     // b>a: (n1&~s1)|(n2&~s2) ; a>=b+3: (s3&~n1)|(s4&~n2)
     u f=(n1&~s1)|(n2&~s2)|(s3&~n1)|(s4&~n2);a_[z]^=f;}}
  std::swap(A,B);
  if(p>0){double N=(double)C*H*64;while(next<N){u q=(u)next;int w=q&63;q>>=6;int c=q/H,z=q%H;B[c*Z+M+z]^=1ULL<<w;next+=1+floor(log(1-r.f())/logq);}next-=N;}}
 // wipe beyond an empty cut of 3 rows in margins, per world; returns worlds with stuff near wall
 u wipe(){u bad=0;
  std::vector<u>row(Z,0);for(int c=0;c<C;c++)for(int z=0;z<Z;z++)row[z]|=A[c*Z+z]|B[c*Z+z];
  {u cut=0,keepmask=~0ULL;std::vector<u>kill(Z,0);for(int z=M+H+4;z<Z-1;z++){kill[z]=cut;u e=~(row[z-1]|row[z]|row[z-2]);cut|=e;}
   for(int c=0;c<C;c++)for(int z=M+H+4;z<Z;z++){u k=z<Z-1?kill[z]:cut;A[c*Z+z]&=~k;B[c*Z+z]&=~k;}bad|=row[Z-4]&~cut;}
  {u cut=0;std::vector<u>kill(Z,0);for(int z=M-5;z>0;z--){kill[z]=cut;u e=~(row[z+1]|row[z]|row[z+2]);cut|=e;}
   for(int c=0;c<C;c++)for(int z=M-5;z>=0;z--){u k=z?kill[z]:cut;A[c*Z+z]&=~k;B[c*Z+z]&=~k;}bad|=row[3]&~cut;}
  return bad;}
 void count(int*o){memset(o,0,64*sizeof(int));for(int c=0;c<C;c++)for(int z=M;z<M+H;z++)for(u v:{A[c*Z+z],B[c*Z+z]})while(v){o[__builtin_ctzll(v)]++;v&=v-1;}}
};
inline std::vector<std::pair<int,int>> shape(const char*s){ // rows separated by '/'
 std::vector<std::pair<int,int>>G;int x=0,y=0;for(;*s;s++){if(*s=='/'){y++;x=0;}else{if(*s=='#')G.push_back({x,y});x++;}}return G;}
