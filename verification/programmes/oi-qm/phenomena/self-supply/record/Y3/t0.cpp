#include "eng.h"
// engine versus raw rule, 3-D, open zeros replaced by stripes outside; random marks
int main(){ typedef S<7,1> T; std::mt19937 r(1); int bad=0;
 for(int rep=0;rep<200;rep++){ T s;s.clr();s.t=1; static int8_t X[3][17][17][64];
  auto bg=[](int t,int x,int y){return ((t>>1)+x+y)&1;};
  for(int k=0;k<14;k++){int x=2+r()%3,y=2+r()%3,z=(int)(r()%5)-2; T::f((r()&1)?s.a[x*7+y]:s.b[x*7+y],z);}
  // raw arrays: index x+5,y+5,z+32
  for(int x=0;x<17;x++)for(int y=0;y<17;y++)for(int z=0;z<64;z++){int in=x>=5&&x<12&&y>=5&&y<12;X[0][x][y][z]=bg(0,x+1,y+1)^(in&&T::g(s.a[(x-5)*7+y-5],z-32));X[1][x][y][z]=bg(1,x+1,y+1)^(in&&T::g(s.b[(x-5)*7+y-5],z-32));}
  for(int t=1;t<25;t++){ s.step(); auto&A=X[(t-1)%3],&B=X[t%3],&C=X[(t+1)%3];
   for(int x=0;x<17;x++)for(int y=0;y<17;y++)for(int z=0;z<64;z++){ auto v=[&](int a,int b,int c)->int{if(a<0||b<0||a>16||b>16||c<0||c>63)return bg(t,a+1,b+1);return B[a][b][c];};
     int m=v(x-1,y,z)+v(x+1,y,z)+v(x,y-1,z)+v(x,y+1,z)+v(x,y,z-1)+v(x,y,z+1); C[x][y][z]=((m+1)/3-A[x][y][z])&1;
     int in=x>=5&&x<12&&y>=5&&y<12; int want=bg(t+1,x+1,y+1)^(in&&T::g(s.b[(x-5)*7+y-5],z-32)); if(want!=C[x][y][z])bad++; } } }
 printf("engine vs raw rule mismatches %d\n",bad);}
