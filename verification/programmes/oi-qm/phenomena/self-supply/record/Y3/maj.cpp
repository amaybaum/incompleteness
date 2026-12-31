// stdin: lines with seed list; for each: contact c next to a held column, 2 lanes; random long words; exact world
#include "eng.h"
#include <iostream>
#include <sstream>
#include <regex>
const int G=9,C0=3;typedef S<G,24> T;int I(int x,int y){return (x+C0)*G+y+C0;}
std::map<std::string,int> wh;int ZC=8;long nA,nM,gA,gM;std::map<std::string,std::pair<long,std::string>> tab;std::map<std::string,size_t> best;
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

   auto same2=[&](T&s,T&R,std::vector<int>&L,int e){for(int i=0;i<G*G;i++){bool lane=i==e;for(int f:L)lane|=i==f;for(int z=-9;z<=9;z++){if(T::g(s.b[i],z)!=T::g(R.b[i],z)||T::g(s.a[i],z)!=T::g(R.a[i],z))return false;}}return true;};
   int F=fr.size(); auto ud=[&](T&s,int i){int up=0,dn=0,mid=0;for(int z=-32*24;z<32*24;z++)if(T::g(s.b[i],z)){if(T::g(s.a[i],z-1)&&z>8)up++;else if(T::g(s.a[i],z+1)&&z<-8)dn++;else mid++;}char b[40];sprintf(b,"%du%dd%s",up,dn,mid?"!":"");return std::string(b);};
   for(int ms=1;ms<(1<<F);ms++){int k=__builtin_popcount(ms);if(k<2)continue;std::vector<int> L;for(int i=0;i<F;i++)if(ms>>i&1)L.push_back(fr[i]);
    for(int D=0;D<(1<<k);D++)for(int h0=-6;h0<=6;h0++)for(int ph=0;ph<p;ph++){int x=L[0]/G-C0,y=L[0]%G-C0;if((x+y+h0+t1+off+ph)&1)continue;if((D==0||D==(1<<k)-1)&&h0)continue;
      static T s;std::string key;bool ok=true,fires=false;for(int in=(1<<k)-1;in>0&&ok;in--){s=st;for(int i=0;i<k;i++)if(in>>i&1){int d=(D>>i&1)?1:-1;put(s,L[i],d,t1+off+ph-d*h0);}
        while(s.t<Ta)s.step(A2);
        for(int i=0;i<G*G&&ok;i++){bool lane=i==e;for(int f:L)lane|=i==f;if(!lane&&(memcmp(s.b[i],ref1.b[i],sizeof s.b[i])||memcmp(s.a[i],ref1.a[i],sizeof s.a[i])))ok=false;}
        if(!ok)break;key+=" ["+std::to_string(in)+":";for(int i=0;i<k;i++)key+=ud(s,L[i])+(i<k-1?",":"|");std::string o=ud(s,e);key+=o+"]";int tot=0;for(int i=0;i<k;i++)tot+=cnt(s,L[i]);if(tot!=__builtin_popcount(in)||o!="0u0d")fires=true;}
      if(!ok||!fires||key.find('!')!=std::string::npos)continue;
      // reactive set
      std::set<int> re;for(int in=1;in<(1<<k);in++){s=st;static T z0;for(int i=0;i<k;i++)if(in>>i&1){int d=(D>>i&1)?1:-1;put(s,L[i],d,t1+off+ph-d*h0);}while(s.t<Ta)s.step(A2);bool il=cnt(s,e)==0;for(int i=0;i<k;i++){if(cnt(s,L[i])!=(in>>i&1))il=false;}if(!il)re.insert(in);}
      bool AND=k==2&&re==std::set<int>{3}&&(D==0||D==3),MAJ=k==3&&re==std::set<int>{3,5,6,7}; if(!MAJ)continue;
      (AND?nA:nM)++; bool good=true;int uses=0;std::string why;
      int SS=p*((24+p-1)/p),PP=p*((2*SS+2+p-1)/p)-2; const int NB=6; 
      static T ref3;static int lastp=-1; const int Te3=t1+off+p+NB*PP+2*NB+60;
      for(int rep=0;rep<9&&good;rep++){ s=st;int bad=rep%3; std::vector<int> bit(NB);
        for(int q=0;q<NB;q++){bit[q]=r()&1;for(int sl=0;sl<2;sl++)for(int i=0;i<k;i++){int b=(bit[q]==sl);if(!AND&&i==bad){if(rep>=6)b=r()&1;else if(rep>=3)b=0;}if(b){int d=(D>>i&1)?1:-1;put(s,L[i],d,t1+off+ph-d*h0+q*PP+sl*SS);}}}
        int tn=t1+off+ph,q=0,sl=0,h=0; while(s.t<Te3){s.step(A2); if(q<NB){int ts=tn+q*PP+sl*SS+2*q+((sl&&bit[q]==0)?2:0);
           if(s.t==ts-2)h=0; if(s.t>=ts-1&&s.t<=ts+2&&T::g(s.b[e],h0))h=1; if(s.t==ts+3){if(h!=(bit[q]==sl)){good=false;why="use"+std::to_string(q);break;}if(sl){q++;sl=0;}else sl=1;uses++;}}}
        if(good){ref3=st;while(ref3.t<Te3)ref3.step(act);if(!same2(s,ref3,L,e)){good=false;why="source";}} }
      wh[(AND?"A ":"M ")+why]++; if(why=="source"||why=="use5"||why=="use4"){printf("NEAR %s p%d D%d e %d,%d h0 %d ph %d lanes",why.c_str(),p,D,e/G-C0,e%G-C0,h0,ph);for(int f:L)printf(" %d,%d",f/G-C0,f%G-C0);for(auto&q:sd)printf(" (%d;%d,%d,%d)",q[0],q[1],q[2],q[3]);printf(" ::%s\n",key.c_str());}
      if(good){(AND?gA:gM)++;printf("%s p%d D%d e %d,%d h0 %d ph %d lanes",AND?"ANDOUT":"MAJ",p,D,e/G-C0,e%G-C0,h0,ph);for(int f:L)printf(" %d,%d",f/G-C0,f%G-C0);for(auto&q:sd)printf(" (%d;%d,%d,%d)",q[0],q[1],q[2],q[3]);printf(" ::%s\n",key.c_str());fflush(stdout);}
    }}
  }}
 for(auto&z:tab)printf("%6ld %s :: %s\n",z.second.first,z.first.c_str(),z.second.second.c_str());
 for(auto&w:wh)fprintf(stderr,"%s: %d\n",w.first.c_str(),w.second);fprintf(stderr,"AND parallel single %ld repeated %ld; MAJ single %ld repeated %ld\n",nA,gA,nM,gM);fprintf(stderr,"sources %d gates %d\n",n,ng);}
