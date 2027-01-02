// One parity half of the raw rounded rule, q=2. s(r)=X(t,r) for the t of the right parity; even and odd cells are updated in turn:
// s(r) ^= [2 <= number of ones among six neighbours <= 4].  64 cells of x per word.  x,y periodic, z closed by fixed zeros.
// usage: bgfront NX NY NZ rho T seed kind a step bg w   bg 1: diagonal layers; 2: zero tube 2w x 2w along z inside layers; 3: like 2, seed only in tube
#include <cstdio>
#include <cstdlib>
#include <cstdint>
#include <vector>
#include <random>
#include <cmath>
using namespace std; typedef uint64_t u;
int main(int c,char**v){int NX=atoi(v[1]),NY=atoi(v[2]),NZ=atoi(v[3]);double rho=atof(v[4]);long T=atol(v[5]);mt19937_64 g(atoi(v[6]));int kind=atoi(v[7]),a=atoi(v[8]);long step=atol(v[9]);int bg=atoi(v[10]),w=atoi(v[11]);auto tube=[&](int x,int y){return bg>=2&&abs(x-NX/2)<w&&abs(y-NY/2)<w;};
 int W=NX/64;size_t P=(size_t)W*NY;vector<u>s(P*(NZ+2),0);
 auto at=[&](int x,int y,int z)->u&{return s[((size_t)(z+1)*NY+y)*W+x/64];};
 if(bg)for(int z=-1;z<=NZ;z++)for(int y=0;y<NY;y++)for(int x=0;x<NX;x++)if(!tube(x,y)&&(((x+y+z+400)/2)&1))at(x,y,z)|=(u)1<<(x%64);
 double L=log(1-rho);uniform_real_distribution<double>U(0,1);double N=(double)NX*NY*NZ,p=0;
 if(rho>0)while(1){p+=1+floor(log(1-U(g))/L);if(p-1>=N)break;size_t q=p-1;s[P+q/64]^=(u)1<<(q%64);}
 if(kind==1)for(int z=0;z<a;z++)for(int y=0;y<NY;y++)for(int x=0;x<NX;x++)if(bg<3||tube(x,y))if(g()&1)at(x,y,z)^=(u)1<<(x%64);
 vector<u>s0=s;const u E=0x5555555555555555ull;
 for(long t=0;t<=T;t++){
  if(t%step==0){int fi=-1,fo=-1;for(int z=0;z<NZ;z++){long di=0,ni=0,dq=0,no=0;for(int y=0;y<NY;y++)for(int x=0;x<NX;x++){int e=(s[P*(z+1)+(size_t)y*W+x/64]^s0[P*(z+1)+(size_t)y*W+x/64])>>(x%64)&1;if(tube(x,y)){ni++;di+=e;}else{no++;dq+=e;}}if(ni&&di>0.2*ni)fi=z;if(no&&dq>0.2*no)fo=z;}
   printf("%ld:%d/%d ",t,fi,fo);fflush(stdout);if(fo>=NZ-3)break;}
  for(int z=0;z<NZ;z++){u*S=&s[P*(z+1)];for(int y=0;y<NY;y++){u*r=S+y*W,*n=S+(y+1==NY?0:y+1)*W,*m=S+(y?y-1:NY-1)*W,*up=r+P,*dn=r-P;u M=((z+y+t)&1)?~E:E;
    for(int i=0;i<W;i++){u q=r[i],l=(q<<1)|(r[i?i-1:W-1]>>63),h=(q>>1)|(r[i+1==W?0:i+1]<<63);
     u A=l,B=h,C=n[i],D=m[i],F=up[i],G=dn[i];u s1=A^B^C,c1=(A&B)|(C&(A^B)),s2=D^F^G,c2=(D&F)|(G&(D^F)),lo=s1^s2,c3=s1&s2,two=c1^c2^c3,four=(c1&c2)|(c3&(c1^c2));
     r[i]=q^(((two&~four)|(four&~two&~lo))&M);}}}
 }
 puts("");}
