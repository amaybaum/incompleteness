// full six-neighbour rounded rule, q=8, grid 4x4xN, two words on stripes k=0,2. args: N0 H mirror Z PS nR R.. nL L.. for word1, same for word2, then nsnap times
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <cmath>
using namespace std; typedef unsigned char u8; static const int F[7]={1,0,-2,0,2,0,-1};
static int ck(int t){static const int c[4]={1,0,-1,0};return c[((t%4)+4)%4];} static int pl(int z,int t,int c){int k=3*z-t+c-2;if(k<0||k>6)return 0;return(2*((t%2+2)%2)-1)*F[k];}
int main(int c,char**v){int p=1;auto I=[&]{return atoi(v[p++]);};int Z0=I(),H=I(),mir=I(),Z=I(),PS=I();int n=2*Z0+1;vector<int>R[2],L[2];for(int s=0;s<2;s++){int k=I();while(k--)R[s].push_back(I());k=I();while(k--)L[s].push_back(I());}
 int ns=I();vector<int>S;while(ns--)S.push_back(I());
 auto dis=[&](int s,int t,int z,bool core)->int{int d=(abs(z)==72)*ck(t)+pl(z,t,0);if(core)return d;if(mir&&z==Z)d+=ck(t-PS);for(int q:R[s])d+=pl(z,t,q);for(int q:L[s])d+=pl(-z,t,q);return d;};
 auto X=[&](int x,int y,int t,int z,bool core){int k=(x+y)%4;return k%2?3:3+(y%2?-1:1)*dis(k/2,t,z,core);};
 vector<u8>a(16*n),b(16*n);for(int x=0;x<4;x++)for(int y=0;y<4;y++)for(int i=0;i<n;i++){a[(x*4+y)*n+i]=X(x,y,-1,i-Z0,0);b[(x*4+y)*n+i]=X(x,y,0,i-Z0,0);}
 int si=0;bool range=true;
 for(int t=1;t<=H;t++){for(int x=0;x<4;x++)for(int y=0;y<4;y++){u8*A=&a[(x*4+y)*n];const u8*B=&b[(x*4+y)*n],*b1=&b[(((x+1)&3)*4+y)*n],*b2=&b[(((x+3)&3)*4+y)*n],*b3=&b[(x*4+((y+1)&3))*n],*b4=&b[(x*4+((y+3)&3))*n];
   auto up=[&](int i,int l,int r){int s=B[l]+B[r]+b1[i]+b2[i]+b3[i]+b4[i];A[i]=(u8)(((s+1)/3-A[i])&7);};
   up(0,n-1,1);for(int i=1;i<n-1;i++){int s=B[i-1]+B[i+1]+b1[i]+b2[i]+b3[i]+b4[i];A[i]=(u8)((((s+1)*43)>>7)-A[i])&7;}up(n-1,n-2,0);}
  a.swap(b);
  if(si<(int)S.size()&&t==S[si]){si++; // report site 72 on every column, and region equality with the core at local time 0
   printf("t %d raw72",t);for(int k=0;k<16;k++)printf(" %d",b[k*n+Z0+72]);
   bool eq=true;for(int x=0;x<4;x++)for(int y=0;y<4;y++)for(int z=-100;z<=100;z++){if(a[(x*4+y)*n+z+Z0]!=X(x,y,-1,z,1)||b[(x*4+y)*n+z+Z0]!=X(x,y,0,z,1))eq=false;}
   printf(" region_initial %d edge %d%d\n",eq,b[Z0*0],b[n-1]);}
 }
}
