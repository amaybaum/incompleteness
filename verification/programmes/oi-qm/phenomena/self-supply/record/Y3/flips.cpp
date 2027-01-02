// one extra wrong cell near the running gate; dual-rail words on both lanes (each use: one mover per lane, slot 0 or slot 1)
#include "eng.h"
typedef S<9,10> T;int I(int x,int y){return (x+4)*9+y+3;}
int main(){ const int Q=20;std::mt19937 r(3);std::map<std::string,long> tab,where;long nn=0;
 for(int mode=0;mode<2;mode++){ // 0: stream of ordinary bits, 1: dual rail
 tab.clear();
 for(int x=-4;x<=3;x++)for(int y=-1;y<=4;y++)for(int h=-5;h<=5;h++)for(int ft=60;ft<66;ft++){ if((x+y+h+ft+1)&1)continue; // parity world of the device: x+y+z+t odd
   const int NU=8;bool X[NU],Y[NU];for(int j=0;j<NU;j++){X[j]=r()&1;Y[j]=r()&1;if(mode)Y[j]=X[j];}
   static T s;s.clr();s.t=1;auto A=[&](bool n,int x,int y,int z){T::f((n?s.b:s.a)[I(x,y)],z);};
   A(0,0,1,0);A(0,1,1,-1);A(0,1,1,1);A(1,1,0,-1);A(1,1,1,0);A(1,2,1,1);
   std::vector<int> tm;std::vector<bool> w;std::vector<bool> av,bv;
   if(!mode)for(int j=0;j<NU;j++){tm.push_back(20+j*Q);av.push_back(X[j]);bv.push_back(Y[j]);w.push_back(X[j]&&Y[j]);}
   else for(int j=0;j<NU;j++)for(int k=0;k<2;k++){tm.push_back(20+j*2*Q+k*Q);bool v=(X[j]==(k==1));av.push_back(v);bv.push_back(v);w.push_back(v);}
   for(size_t j=0;j<tm.size();j++){int d=tm[j]-1;if(av[j]){A(1,-2,1,-d);A(0,-2,1,-d-1);}if(bv[j]){A(1,-1,2,d);A(0,-1,2,d+1);}}
   int N=0;int err=0,late=0,miss=0,fals=0,lasterr=-1;size_t j=0;int NJ=tm.size();if(mode)NJ=10;std::vector<int> fire;
   int Tend=tm[NJ-1]+2*NJ+8;while(s.t<Tend){s.step();if(s.t==ft)T::f(s.b[I(x,y)],h);if(T::g(s.b[I(-1,1)],0))fire.push_back(s.t);}
   // compare in windows: expected tick = tm+2N+1, allow up to 4 ticks shift
   std::vector<int> got(NJ,0);std::vector<int> ex;for(int q=0;q<NJ;q++){ex.push_back(tm[q]+2*N+1);if(w[q])N++;}
   int extra=0;for(int f:fire){int b=-1;for(int q=0;q<NJ;q++)if(abs(f-ex[q])<=6)b=q;if(b<0)extra++;else got[b]++;}
   int wrong=0,lastw=-1;bool ff=false;for(int q=0;q<NJ;q++){bool g=got[q]>0;if(g!=w[q]){wrong++;lastw=q;if(g)ff=true;}}
   bool exact=true;{std::vector<int> e;for(int q=0;q<NJ;q++)if(w[q])e.push_back(ex[q]);exact=e==fire;}
   std::string k=exact?"1 no effect":(!wrong&&!extra)?"2 right, shifted":(lastw<=3&&!ff&&extra<=1)?"3 one early use lost, later right":"4 later uses spoiled";
   tab[k]++;char z[30];sprintf(z,"%d,%d",x,y);if(k[0]=='4')where[z]++;
 }
 long t=0;for(auto&k:tab)t+=k.second;printf("mode %d: %ld flips\n",mode,t);for(auto&k:tab)printf("   %s: %ld\n",k.first.c_str(),k.second);}
 for(auto&k:where)printf(" %s:%ld",k.first.c_str(),k.second);printf("\n");}
