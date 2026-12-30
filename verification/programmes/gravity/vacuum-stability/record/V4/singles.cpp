// reads patterns: "K M Lz T" then T*K*M*Lz bits (t,x,y,z order). For each: all single flips (rod + margin 1), fate after 200 ticks
#include "tube.h"
const int W=14; const int Z=64*W;
int main(){ int K,M,Lz,T; int id=0; while(scanf("%d %d %d %d",&K,&M,&Lz,&T)==4){ std::vector<int> p(T*K*M*Lz); for(auto&i:p)scanf("%d",&i);
  auto P=[&](int t,int x,int y,int z){ x--;y--; if(x<0||y<0||x>=K||y>=M)return 0; return p[(((t%T+T)%T*K+x)*M+y)*Lz+((z%Lz)+Lz)%Lz];};
  int X=K+2,Y=M+2; int bounded=0,lin=0,other=0,heal=0,site=0,tot=0; long worst=0; std::string det;
  for(int t0=0;t0<T;t0++){ // reference
    // store reference run
    Tube<W> r(X,Y); for(int x=0;x<X;x++)for(int y=0;y<Y;y++)for(int z=0;z<Z;z++){ if(P(t0-1,x,y,z))r.A(x,y)[z>>6]|=1ull<<(z&63); if(P(t0,x,y,z))r.b[(x*Y+y)*W+(z>>6)]|=1ull<<(z&63);}
    Tube<W> r0=r; std::vector<std::vector<u>> ref; for(int s=0;s<=200;s++){ref.push_back(r.b); r.step();}
    for(int x=0;x<X;x++)for(int y=0;y<Y;y++)for(int z=Z/2;z<Z/2+Lz;z++){ if(!((x+y+z+t0)&1))continue; // x,y shifted by 1 each: parity kept
      Tube<W> e=r0; e.b[(x*Y+y)*W+(z>>6)]^=1ull<<(z&63); int m[4]={0,0,0,0}; bool onsite=true; int mid=0;
      for(int s=0;s<=200;s++){ int c=0; for(int i=0;i<X*Y*W;i++){ u d=e.b[i]^ref[s][i]; if(d){c+=__builtin_popcountll(d); int w=i%W; if(i/W!=x*Y+y||(d&~((w==(z>>6))?1ull<<(z&63):0)))onsite=false; if(s>185&&w>=6&&w<8)mid+=1;} }
        if(s>=1){int k=(s-1)/50; m[k]=std::max(m[k],c);} e.step(); }
      tot++; if(onsite)site++; if(!mid)heal++; char kind; if(m[3]<=m[2]&&m[2]<=std::max(m[1],m[0])){bounded++;kind='b';} else if(std::abs((m[3]-m[2])-(m[2]-m[1]))<=3){lin++;kind='l';} else {other++;kind='?';} worst=std::max(worst,(long)m[3]);
      if(getenv("DET")){char q[99];sprintf(q,"  t%d (%d,%d,%d) %c max %d %d %d %d%s%s\n",t0,x-1,y-1,z-Z/2,kind,m[0],m[1],m[2],m[3],onsite?" onsite":"",mid?"":" healed");det+=q;} } }
  printf("#%d %dx%d Lz%d T%d singles %d: bounded %d (onsite %d, healed %d) linear %d other %d worst %ld\n%s",id++,K,M,Lz,T,tot,bounded,site,heal,lin,other,worst,det.c_str()); fflush(stdout);} }
