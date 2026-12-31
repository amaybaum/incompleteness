#include <cstdint>
#include <cstdio>
#include <vector>
#include <cassert>
#include <algorithm>
#include <unordered_map>
// Exhaust all 4x4 terminal masks. Right coordinates are reflected locally.
// f = 0..15 one flip in D, 16..31 in C, 32 clean. Rows cover independent inputs.
using u=unsigned;
inline u diagonals(u a){return (a&(a>>5)&0x777) | (((a>>1)&(a>>4)&0x777)<<12);}
inline u pairmask(u a,u b){u x=((a&(b>>12))|(b&(a>>12)))&0x777;x^=x<<1;return x^(x<<4);}
inline u F(u x,u y){return pairmask(diagonals(x),diagonals(y));}
inline u rev(u x){return ((x&15)<<12)|((x&240)<<4)|((x&3840)>>4)|(x>>12);}
inline bool fire(u x,u y){return (((x&0x420)==0x420)&&((y&0x240)==0x240))||(((x&0x240)==0x240)&&((y&0x420)==0x420));}
const u C=0x9669,D=0x6ff6;
struct arm {u m,pm,contact[17];};
arm make(u x){
 arm k{};
 k.m=x;k.pm=diagonals(x);
 for(int i=0;i<=16;i++)k.contact[i]=F(x,D^(i==16?0:1u<<i));
 return k;
}
struct Part {u l,r,w;};
inline Part part(const arm &a,u join,int j){
 u d=j>=16?D:D^(1u<<j),c=j<16||j==32?C:C^(1u<<(j-16));
 u p=a.contact[j<16?j:16],g=F(d,c);
 u x=p^join, mark=p^g, h=F(x,mark);
 return {x,h,mark};
}
inline bool test(const arm &a,const arm &b,u join,int f,int row){
 Part l=part(a,join,f),r=part(b,rev(join),32);
 u u0=F(l.l,rev(r.l)),l2=u0^l.r,r2=rev(u0)^r.r;
 u u1=F(l2,rev(r2));
 u s[2],t[2];
 u d=f>=16?D:D^(1u<<f),c=f<16||f==32?C:C^(1u<<(f-16)),g=F(d,c);
 for(int k=0;k<2;k++){
  u B=k?0xcc33:0x33cc;
  s[k]=u1^F(l2,l.r^F(l.w,g^F(c,B)));
  t[k]=rev(u1)^F(r2,r.r^F(r.w,0xf99f^F(C,B)));
 }
 if(fire(s[0],rev(t[0]))||!fire(s[1],rev(t[1])))return false;
 if(row)return !fire(s[1],rev(t[0]))&&fire(s[0],rev(t[1]));
 return true;
}
int main(){
 std::unordered_map<u,std::vector<u>> groups;
 std::vector<arm> v;
 for(u i=0;i<65536;i++){
  auto &g=groups[diagonals(i)];
  if(g.empty()) v.push_back(make(i));
  g.push_back(i);
 }
 printf("arms %zu\n",v.size());fflush(stdout);
 long long clean=0,selects=0,raw=0;int best=0,coreMax=-1,totalMax=-1;
 u ax=0,bx=0;
 for(auto &a:v)for(auto &b:v){
  u join=F(a.m,rev(b.m));
  if(!test(a,b,join,32,0))continue;
  clean++;
  bool ok=true;
  for(int j=16;j<32&&ok;j++)
   ok=test(a,b,join,j,1)&&test(b,a,rev(join),j,1);
  if(!ok)continue;
  selects++;
  int n=0;
  for(int j=0;j<16;j++)n+=test(a,b,join,j,0)+test(b,a,rev(join),j,0);
  best=std::max(n,best);
  // A flip of the terminal itself distinguishes members of a signature.
  // Cost for left toggles is independent of the right representative.
  auto count=[&](const arm &x,const arm &y){
   int mx=0;u winner=0;
   for(u q:groups.at(x.pm)){
    int ok=0;
    for(int k=0;k<16;k++){
     auto z=make(q^(1u<<k));
     ok+=test(z,y,F(z.m,rev(y.m)),32,0);
    }
    if(ok>mx)mx=ok,winner=q;
   }
   return std::make_pair(mx,winner);
  };
  auto l=count(a,b),r=count(b,a);
  raw+=groups.at(a.pm).size()*groups.at(b.pm).size();
  coreMax=std::max(coreMax,l.first+r.first);
  if(n+l.first+r.first>totalMax){
   totalMax=n+l.first+r.first;ax=l.second;bx=r.second;
  }
 }
 printf("clean %lld selects %lld raw %lld best D %d best core %d best combined %d example %04x %04x\n",clean,selects,raw,best,coreMax,totalMax,ax,bx);
 assert(v.size()==10404 && clean==540964 && selects==498 && best==24 && raw==21218 && coreMax==16 && totalMax==40);
}
