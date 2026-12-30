#include "sim.h"
// fronts: kind 0: plane sx x+sy y+sz z = t-u ; kind 1: line sx x+sy y=t-u on z=c. exact solutions when alone
struct Fr{int kind,sx,sy,sz,c,u;};
inline int occ(const std::vector<Fr>&F,int x,int y,int z,int t){int r=0;for(auto&f:F){if(f.kind==0)r|=(f.sx*x+f.sy*y+f.sz*z==t-f.u);else r|=(z==f.c&&f.sx*x+f.sy*y==t-f.u);}return r;}
struct Run{Sim s;std::vector<Fr>F;int t,H;
 Run(int N,std::vector<Fr>f):s(N),F(f),t(0),H(N/2){int N_=N;for(int z=0;z<N_;z++)for(int y=0;y<N_;y++)for(int x=0;x<N_;x++){if(occ(F,x-H,y-H,z-H,0))s.flip(s.a,x,y,z);if(occ(F,x-H,y-H,z-H,-1))s.flip(s.b,x,y,z);}}
 void setb(int x,int y,int z){int v=occ(F,x-H,y-H,z-H,t);if(s.get(s.a,x,y,z)!=v)s.flip(s.a,x,y,z);}
 void step(){s.step();t++;int N=s.N;for(int p=0;p<N;p++)for(int q=0;q<N;q++){setb(0,p,q);setb(N-1,p,q);setb(p,0,q);setb(p,N-1,q);setb(p,q,0);setb(p,q,N-1);}}
 int now(int x,int y,int z){return s.get(s.a,x+H,y+H,z+H);} int before(int x,int y,int z){return s.get(s.b,x+H,y+H,z+H);}
 void flipnow(int x,int y,int z){s.flip(s.a,x+H,y+H,z+H);}
 // difference to the pure drive inside |.|<=r
 std::vector<std::array<int,4>> diff(int r);
};
inline std::vector<std::array<int,4>> Run::diff(int r){std::vector<std::array<int,4>>o;for(int z=-r;z<=r;z++)for(int y=-r;y<=r;y++)for(int x=-r;x<=r;x++)for(int k=0;k<2;k++){int v=k?before(x,y,z):now(x,y,z);if(v!=occ(F,x,y,z,t-k))o.push_back({x,y,z,k});}return o;}
