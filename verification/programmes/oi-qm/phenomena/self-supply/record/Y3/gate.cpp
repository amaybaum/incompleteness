// stdin: lines with seed list; for each: contact c next to a held column, 2 lanes; random long words; exact world
#include "eng.h"
#include <iostream>
#include <sstream>
#include <regex>
const int G=9,C0=3;typedef S<G,24> T;int I(int x,int y){return (x+C0)*G+y+C0;}
int ZC=8;
int main(int c,char**v){int NN=atoi(v[1]),Q=atoi(v[2]);std::string l;int n=0,ng=0;std::mt19937 r(7);
 while(std::getline(std::cin,l)){int p;sscanf(l.c_str(),"fr%*d p%d",&p);std::vector<std::array<int,4>> sd;{const char*s=l.c_str();while((s=strchr(s,'('))){std::array<int,4> q;sscanf(s,"(%d;%d,%d,%d)",&q[0],&q[1],&q[2],&q[3]);sd.push_back(q);s++;}}
  n++;uint8_t act[G*G]={0};int mx=0,my=0;for(auto&q:sd){mx=std::max(mx,q[1]);my=std::max(my,q[2]);}for(int x=0;x<=mx;x++)for(int y=0;y<=my;y++)act[I(x,y)]=1;
  static T st;st.clr();st.t=1;for(auto&q:sd)T::f((q[0]?st.b:st.a)[I(q[1],q[2])],q[3]);const int t1=60,off=30;while(st.t<t1)st.step(act);
  // used / streaming columns
  bool used[G*G]={0},fin[G*G];memset(fin,1,sizeof fin);static T q;q=st;for(int k=0;k<p;k++){for(int i=0;i<G*G;i++)for(int z=-12;z<=12;z++)if(T::g(q.b[i],z)){used[i]=1;if(abs(z)>6)fin[i]=0;}q.step(act);}
  auto nbs=[&](int i){return std::array<int,4>{i-1,i+1,i-G,i+G};};
  std::set<int> cc;for(int i=0;i<G*G;i++)if(used[i]&&fin[i])for(int e:nbs(i))if(fin[e]){bool ok=true;for(int f:nbs(e))if(used[f]&&!fin[f])ok=false;if(ok)cc.insert(e);}
  if(cc.empty())continue;
  static T ref1;ref1=st;int Ta=t1+p*((90+p)/p);while(ref1.t<Ta)ref1.step(act);
  const int Te=t1+p*((off+p+NN*Q+2*NN+40+p)/p);static T ref2;ref2=st;while(ref2.t<Te)ref2.step(act);
  for(int e:cc){std::vector<int> fr;for(int f:nbs(e))if(!used[f]&&f/G>0&&f%G>0&&f/G<G-1&&f%G<G-1){bool ok=true;for(int h:nbs(f))if(used[h]&&!fin[h])ok=false;if(ok)fr.push_back(f);}
   uint8_t A2[G*G];memcpy(A2,act,sizeof act);for(int f:fr){A2[f]=1;for(int h:nbs(f))A2[h]=1;}A2[e]=1;
   auto put=[&](T&s,int i,int d,int ta){int z=-d*(ta-s.t);T::f(s.b[i],z);T::f(s.a[i],z-d);};
   auto same=[&](T&s,T&R,int la,int lb,bool all){for(int i=0;i<G*G;i++)if(i!=la&&i!=lb){if(memcmp(s.b[i],R.b[i],sizeof s.b[i])||memcmp(s.a[i],R.a[i],sizeof s.a[i]))return false;}return true;};
   auto cnt=[&](T&s,int i){int k=0;for(int w=0;w<24;w++)k+=__builtin_popcountll(s.b[i][w]);return k;};
   for(size_t i=0;i<fr.size();i++)for(size_t j=0;j<i;j++)for(int d1=-1;d1<=1;d1+=2)for(int d2=-1;d2<=1;d2+=2){ int okph=0,tot=0,wok=0;
     for(int ph=0;ph<p;ph++)for(int h0=-6;h0<=6;h0++){ // both at height h0 at t1+off+ph
      int x=fr[i]/G-C0,y=fr[i]%G-C0;if((x+y+h0+t1+off+ph)&1)continue; if(d1==d2&&h0)continue; int ta=t1+off+ph,a1=ta-d1*h0,a2=ta-d2*h0;
      static T s;s=st;put(s,fr[i],d1,a1);put(s,fr[j],d2,a2);while(s.t<Ta)s.step(A2);if(!same(s,ref1,fr[i],fr[j],1))continue;int ca=cnt(s,fr[i]),cb=cnt(s,fr[j]);if(ca+cb<=2)continue; if(ca+cb>6)continue; 
      // words
      bool ok=true;for(int rep=0;rep<10&&ok;rep++){s=st;int na=0,nb=0,nab=0;for(int k=0;k<NN;k++){int xa=rep==0||(r()&1),xb=rep==0||(r()&1);if(xa)put(s,fr[i],d1,a1+k*Q);if(xb)put(s,fr[j],d2,a2+k*Q);na+=xa;nb+=xb;nab+=xa&xb;}
        while(s.t<Te)s.step(A2);if(!same(s,ref2,fr[i],fr[j],1)||cnt(s,fr[i])!=na+(ca-1)*nab||cnt(s,fr[j])!=nb+(cb-1)*nab){ok=false;}}
      if(ok){ng++;printf("GATE p%d h0 %d ph %d contact %d,%d A %d,%d d%d B %d,%d d%d ech %d %d :",p,h0,ph,e/G-C0,e%G-C0,x,y,d1,fr[j]/G-C0,fr[j]%G-C0,d2,ca-1,cb-1);for(auto&q:sd)printf(" (%d;%d,%d,%d)",q[0],q[1],q[2],q[3]);printf("\n");fflush(stdout);}
     }}
  }}
 fprintf(stderr,"sources %d gates %d\n",n,ng);}
