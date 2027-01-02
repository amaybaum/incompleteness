// V3 R2: endless reader, two pasts, same action inside |z|<=H at slice T. Law of the wrong cells, bounding rectangle -1..4 x -1..4 (exact: columns never leave it).
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <vector>
#include <random>
using namespace std; typedef unsigned char u8;
const int W=6, Zm=420, Z=2*Zm+1; struct S{ u8 c[W+2][W+2][Z]; };
static inline void step(S&o,const S&n,int lo,int hi){ for(int x=1;x<=W;x++)for(int y=1;y<=W;y++){ u8*O=o.c[x][y]; const u8*N=n.c[x][y],*a=n.c[x-1][y],*b=n.c[x+1][y],*c=n.c[x][y-1],*d=n.c[x][y+1];
  for(int z=lo;z<=hi;z++){ u8 p=N[z-1]+N[z+1],k=a[z]+b[z]+c[z]+d[z]; O[z]^=(p>k)|(k>=p+3);} } }
void put(S&s,int x,int y,int z){ if(abs(z)<Zm) s.c[x+2][y+2][z+Zm]^=1; }
int main(int c,char**v){ int trials=atoi(v[1]),seed=atoi(v[2]),q=atoi(v[3]),mk=atoi(v[4]), D=c>5?atoi(v[5]):0, len=c>6?atoi(v[6]):130; int H=2; mt19937 g(seed); int found=0,tot=0;
 // words: 01.. and 10.. then rest
 for(int mode=0;mode<3;mode++){ // rest: all ones, random, zeros
  int nb=230; vector<int> r(nb); for(int i=0;i<nb;i++) r[i]= mode==0?1: mode==1?(g()&1):0;
  S A[2],B[2]; memset(A,0,sizeof A);memset(B,0,sizeof B);
  for(int w=0;w<2;w++){ vector<int> a=r; a[0]=w; a[1]=1-w;
   put(A[w],0,0,0);  put(A[w],0,2,0*0+0); put(A[w],0,2,0); // slice 0: Q at z=0 ; P(0,z): z=0? handled below
   }
  memset(A,0,sizeof A);
  auto P=[&](int n,int z){return (z<0&&z+n>=0&&(z+n)%4==0)||(z>0&&z+2<=n&&(n-z)%4==2)||(z==0&&n%2==0&&n>=2);};
  for(int w=0;w<2;w++){ vector<int> a=r; a[0]=w;a[1]=1-w;
   for(int n=0;n<2;n++){ S&s=n?B[w]:A[w]; if(n==0) put(s,0,0,0); for(int z=-5;z<=5;z++){ if(P(n,z)) put(s,0,2,z); if(P(n,-z)) put(s,1,1,z);} 
     for(int j=0;j<nb;j++) if(a[j]) put(s,2,2,n-2*(1+j*q)); } }
  int T=0; auto diff=[&](S*X,int h){ for(int x=1;x<=W;x++)for(int y=1;y<=W;y++) if(memcmp(X[0].c[x][y]+Zm-h,X[1].c[x][y]+Zm-h,2*h+1)) return true; return false; };
  int lastd=0; for(int t=2;t<60;t++){ for(int w=0;w<2;w++) step(A[w],B[w],1,Z-2); swap(A[0],B[0]);swap(A[1],B[1]); if(diff(B,H)) lastd=t; }
  // redo until lastd+3
  T=lastd+3+D; memset(A,0,sizeof A);memset(B,0,sizeof B);
  for(int w=0;w<2;w++){ vector<int> a=r; a[0]=w;a[1]=1-w;
   for(int n=0;n<2;n++){ S&s=n?B[w]:A[w]; if(n==0) put(s,0,0,0); for(int z=-5;z<=5;z++){ if(P(n,z)) put(s,0,2,z); if(P(n,-z)) put(s,1,1,z);} 
     for(int j=0;j<nb;j++) if(a[j]) put(s,2,2,n-2*(1+j*q)); } }
  for(int t=2;t<=T;t++){ for(int w=0;w<2;w++) step(A[w],B[w],1,Z-2); swap(A[0],B[0]);swap(A[1],B[1]); }
  printf("mode %d q %d: window |z|<=%d equal from slice %d on; action at slices %d,%d\n",mode,q,H,lastd+1,T-1,T);
  int f=0; for(int tr=0;tr<trials;tr++){ S X[2]={A[0],A[1]},Y[2]={B[0],B[1]}; int k=1+g()%mk; int m[8][4]; if(tr==0)k=0;
   if(mk==1&&tr){ k=1; }
   for(int i=0;i<k;i++){ m[i][0]=g()%2; m[i][1]=(int)(g()%W)-1; m[i][2]=(int)(g()%W)-1; m[i][3]=(int)(g()%(2*H+1))-H; if(mk==1){int e=tr-1; m[i][0]=e%2;e/=2;m[i][1]=e%6-1;e/=6;m[i][2]=e%6-1;e/=6;m[i][3]=e%5-2;} for(int w=0;w<2;w++) put(m[i][0]?Y[w]:X[w],m[i][1],m[i][2],m[i][3]); }
   int hit=0,cnt=0; for(int t=T+1;t<T+len;t++){ for(int w=0;w<2;w++) step(X[w],Y[w],1,Z-2); swap(X[0],Y[0]);swap(X[1],Y[1]); if(diff(Y,H)){ if(!hit)hit=t; cnt++; } }
   if(tr==0) printf("  no action: hit %d\n",hit);
   if(hit){ f++; if(f<=(mk==1?6:3)){ printf("  caught at slice %d, %d slices:",hit,cnt); for(int i=0;i<k;i++) printf(" (s%d %d %d %d)",m[i][0],m[i][1],m[i][2],m[i][3]); puts(""); } } }
  printf("  %d of %d actions bring the difference back\n",f,trials); fflush(stdout);
 } }
