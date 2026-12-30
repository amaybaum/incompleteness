// own simulator: rounded rule mod q on a periodic box, uint8, table look-up; a older, b newer; on return a,b are the last two slices
#include <cstdint>
#include <vector>
#include <cstring>
extern "C" void ev(int q,int X,int Y,int Z,uint8_t*a,uint8_t*b,int n){
  std::vector<uint8_t> tab(6*q*q); for(int S=0;S<=6*(q-1);S++)for(int o=0;o<q;o++)tab[S*q+o]=(((S+1)/3-o)%q+q)%q;
  long N=(long)X*Y*Z; uint8_t*A=a,*B=b;
  for(int s=0;s<n;s++){ for(int x=0;x<X;x++)for(int y=0;y<Y;y++){ auto P=[&](int i,int j){return B+((long)((i+X)%X)*Y+(j+Y)%Y)*Z;};
      uint8_t*o=A+((long)x*Y+y)*Z,*c=P(x,y),*u=P(x+1,y),*v=P(x-1,y),*w=P(x,y+1),*k=P(x,y-1);
      for(int z=0;z<Z;z++){int S=u[z]+v[z]+w[z]+k[z]+c[z+1<Z?z+1:0]+c[z?z-1:Z-1]; o[z]=tab[S*q+o[z]];} }
    uint8_t*t=A;A=B;B=t; }
  if(n&1){std::vector<uint8_t> t(a,a+N); memcpy(a,b,N); memcpy(b,t.data(),N);} }
