#include <cstdint>
#include <vector>
#include <utility>
#include <cstdio>
#include <unordered_set>
#include <algorithm>
#include <cassert>
using namespace std;
using M=uint32_t;
using S=uint64_t;
M F(M a,M b){
 M q=((a&(a>>5)&(b>>1)&(b>>4)) |(b&(b>>5)&(a>>1)&(a>>4)))&0x777;
 q^=q<<1;
 return q^(q<<4);
}
M rev(M x){return ((x&15)<<12)|((x&240)<<4)|((x&3840)>>4)|(x>>12);}
bool fire(M x,M y){return (((x&0x420)==0x420)&&((y&0x240)==0x240))||(((x&0x240)==0x240)&&((y&0x420)==0x420));}
vector<M> possible[65536];
vector<M>& effects(M a){
 auto &p=possible[a];
 if(p.empty()){
  bool seen[65536]={};
  for(M m=0;m<65536;m++){
   M f=F(a,m);
   if(!seen[f])p.push_back(f),seen[f]=1;
  }
 }
 return p;
}
S pack(M a,M b,M c,M d){return (S(a)<<48)|(S(b)<<32)|(S(c)<<16)|d;}
M header(M i){
 M C=0x9669^(i==16?0:1u<<i);
 return F(C,0x6ff6)^F(0x6ff6,0x1ff8);
}
// States record the four untouched receiver slices at times t >= 1.
// Stop a branch at a blank central plane. No future output can then fire.
void run(bool symmetric){
 vector<S> work;
 unordered_set<S> seen;
 auto add=[&](S v){if(seen.insert(v).second)work.push_back(v);};
 for(M i=0;i<=16;i++)for(M j=0;j<=16;j++)
   if(symmetric?i==j:i==16||j==16)
    add(pack(header(i),0x33cc,0xcc33,rev(header(j))));
 size_t n=work.size(),dark=0,later=0;
 for(size_t i=0;i<work.size();i++){
  S x=work[i];
  M a=x>>48,b=(x>>32)&65535,c=(x>>16)&65535,d=x&65535;
  M l=F(a,b),r=F(c,d),h=F(b,c),y=l^h,z=h^r;
  if(!fire(b,c)){
   dark++;
   assert(!fire(y,z));
   if(y&&z)later++;
  }
  if(y&&z)for(auto g:effects(a)){
   if(symmetric)add(pack(g^l,y,z,rev(g)^r));
   else for(auto k:effects(d))add(pack(g^l,y,z,k^r));
  }
 }
 printf("%s initial %zu states %zu nonfiring %zu without immediate cut %zu\n",
        symmetric?"mirrored":"independent",n,work.size(),dark,later);
 if(symmetric)assert(n==9 && work.size()==10048 && dark==5862 && later==1366);
 else assert(n==17 && work.size()==53226 && dark==29856 && later==0);
}
int main(){
 assert((F(0x1ff8,0x8ff1)^F(0x6ff6,0x1ff8))==0x33cc);
 run(false);
 run(true);
}
