// raw rounded rule, q=2: a cell toggles its older value iff 2,3,4 of six neighbours are 1.  3-D torus LxLxZ, bits packed along z.
// usage: sim bg family rho T L Z seed stride recfile|-   [par]      bg: stripes flat diag 8x8 tiles
#include <cstdio>
#include <cstdlib>
#include <cstdint>
#include <vector>
#include <random>
#include <string>
#include <cmath>
#include <algorithm>
typedef uint64_t W; using std::string; int L,Z,K; std::vector<W> A,B;
inline W* col(std::vector<W>&v,int x,int y){return &v[((size_t)((x+L)%L)*L+(y+L)%L)*(K+2)+1];}
const char*E8[8]={"01000001","11011110","00100010","10101101","10010100","11011010","00100010","10111101"}; string bg;
inline int bgv(int t,int x,int y,int z){ if(bg=="flat")return 0; if(bg=="stripes")return (t/2+x+y)&1; if(bg=="diag")return (t/2+(x+y+z)/2)&1; if(bg=="8x8")return (t/2+E8[x&7][y&7]-'0')&1; if(bg=="tiles")return (t/2+((x%3==0)==(y%3==0)))&1; return 0;}
static void wrap(std::vector<W>&v){ for(int x=0;x<L;x++)for(int y=0;y<L;y++){W*c=col(v,x,y);c[-1]=c[K-1];c[K]=c[0];} }
static void step(){ wrap(B); // B newer, A older -> A new
 for(int x=0;x<L;x++)for(int y=0;y<L;y++){ W*__restrict o=col(A,x,y);const W*n=col(B,x,y),*p=col(B,x+1,y),*q=col(B,x-1,y),*r=col(B,x,y+1),*s=col(B,x,y-1);
  for(int k=0;k<K;k++){ W g=(n[k]>>1)|(n[k+1]<<63),h=(n[k]<<1)|(n[k-1]>>63),a=p[k],c=q[k],d=r[k],f=s[k];
   W s1=a^c^d,c1=(a&c)|(d&(a^c)),s2=f^g^h,c2=(f&g)|(h&(f^g)),b0=s1^s2,e=s1&s2,b1=c1^c2^e,b2=(c1&c2)|(e&(c1^c2)); o[k]^=(b1&~b2)|(b2&~b1&~b0);} }
 std::swap(A,B); }
std::vector<W> P[2][2]; // background slices, period 4 in t: store t mod 4 patterns
static double wrongfrac(const std::vector<W>&v,int t){ long c=0; for(int x=0;x<L;x++)for(int y=0;y<L;y++){const W*w=col((std::vector<W>&)v,x,y); for(int k=0;k<K;k++){ W b; if(bg=="diag"){b=0;for(int z=0;z<64;z++)b|=(W)bgv(t,x,y,k*64+z)<<z;} else b=bgv(t,x,y,0)?~W(0):0; c+=__builtin_popcountll(w[k]^b);} } return (double)c/((double)L*L*Z);}
int main(int c,char**v){ bg=v[1]; string fam=v[2]; double rho=atof(v[3]); int T=atoi(v[4]); L=atoi(v[5]); Z=atoi(v[6]); int seed=atoi(v[7]); double stride=atof(v[8]); string rec=v[9]; double par=c>10?atof(v[10]):0; K=Z/64; Z=K*64;
 A.assign((size_t)L*L*(K+2),0);B=A; for(int x=0;x<L;x++)for(int y=0;y<L;y++)for(int z=0;z<Z;z++){ if(bgv(0,x,y,z))col(A,x,y)[z>>6]|=W(1)<<(z&63); if(bgv(1,x,y,z))col(B,x,y)[z>>6]|=W(1)<<(z&63);}
 std::mt19937_64 g(seed*7919+13); std::uniform_real_distribution<double>U(0,1); long marks=0;
 auto flip=[&](int s,int x,int y,int z){ z=((z%Z)+Z)%Z; col(s?B:A,x,y)[z>>6]^=W(1)<<(z&63); marks++;}; size_t tot=(size_t)L*L*Z;
 auto each=[&](double p,auto f){ if(p<=0)return; std::geometric_distribution<long> G(p); for(int s=0;s<2;s++)for(size_t i=G(g);i<tot;i+=1+G(g)){int z=i%Z,xy=i/Z;f(s,xy/L,xy%L,z);} };
 if(fam=="indep") each(rho,[&](int s,int x,int y,int z){flip(s,x,y,z);});
 else if(fam=="pairs") each(rho/2,[&](int s,int x,int y,int z){flip(s,x,y,z);flip(1-s,x+1,y,z+(int)(g()%5)-2);});           // close pairs, neighbouring columns
 else if(fam=="clumps") each(rho/8,[&](int s,int x,int y,int z){for(int i=0;i<8;i++)flip(g()&1,x+(i&1),y+((i>>1)&1),z+(int)(g()%4));}); // about 8 cells in 2x2x4x2
 else if(fam=="columns"){ // long-range: whole columns are bad (density par) or clean
   std::vector<char> bad(L*L); for(auto&q:bad)q=U(g)<par; each(rho/par,[&](int s,int x,int y,int z){if(bad[x*L+y])flip(s,x,y,z);}); }
 else if(fam=="domains"){ // long-range along z: density par*rho inside random slabs of 512, empty elsewhere
   std::vector<char> bad(Z/512+1); for(auto&q:bad)q=U(g)<1/par; each(rho*par,[&](int s,int x,int y,int z){if(bad[z/512])flip(s,x,y,z);}); }
 else if(fam=="word"){ // one random block, period par in z and 8 in x,y, repeated everywhere
   int p=(int)par; for(int s=0;s<2;s++)for(int x=0;x<8;x++)for(int y=0;y<8;y++)for(int z=0;z<p;z++)if(U(g)<rho)for(int X=x;X<L;X+=8)for(int Y=y;Y<L;Y+=8)for(int k=z;k<Z;k+=p)flip(s,X,Y,k);}
 else if(fam=="lattice"){ // one mark per cell of a regular lattice, unknown phase. par = spacing in z, 4 columns apart in x,y (density 1/(32 par))
   int p=(int)par,a=g()%4,b=g()%4,d=g()%p; for(int X=a;X<L;X+=4)for(int Y=b;Y<L;Y+=4)for(int k=d;k+p<=Z;k+=p)flip(0,X,Y,k);}
 else if(fam=="decay"){ // density rho*min(1,(|z-Z/2|/16)^-par)
   each(rho,[&](int s,int x,int y,int z){ double r=std::abs(z-Z/2)/16.0; if(r<1||U(g)<pow(r,-par))flip(s,x,y,z);}); }
 else if(fam=="source"||fam=="nosource"){ each(rho,[&](int s,int x,int y,int z){flip(s,x,y,z);}); int m=L/2,q=Z/2; if(fam=="source"){flip(0,m,m,q);flip(1,m,m,q+1);flip(1,m,m+1,q);} } // one endless source: signal and waiting cell beside it
 else if(fam=="drop"){ int r=(int)par; for(int s=0;s<2;s++)for(int x=0;x<L;x++)for(int y=0;y<L;y++)for(int z=0;z<Z;z++) if(abs(x-L/2)<=r&&abs(y-L/2)<=r&&abs(z-Z/2)<=r){ if(g()&1)flip(s,x,y,z);} each(rho,[&](int s,int x,int y,int z){flip(s,x,y,z);}); }
 FILE*f=rec=="-"?0:fopen(rec.c_str(),"wb"); const int NP=4;
 auto record=[&](std::vector<W>&S,int t){ if(!f)return; std::vector<unsigned char> buf(NP*L*L); for(int p=0;p<NP;p++){int z=fam=="decay"?Z/2+3*p:32+p*(Z/NP); for(int x=0;x<L;x++)for(int y=0;y<L;y++){int q=0;for(int j=0;j<3;j++){ q|=(int)(((col(S,x,y)[(z+j)>>6]>>((z+j)&63))&1)^bgv(t,x,y,z+j))<<j;} buf[(p*L+x)*L+y]=q;}} fwrite(buf.data(),1,buf.size(),f);};
 record(A,0);record(B,1);
 printf("# %s %s rho %g L %d Z %d seed %d par %g marks/cell/slice %.6f\n",bg.c_str(),fam.c_str(),rho,L,Z,seed,par,marks/2.0/tot); double next=16;
 for(int t=2;t<=T;t++){ step(); record(B,t); if(t>=next||t==T){ double w=(wrongfrac(A,t-1)+wrongfrac(B,t))/2; if(fam=="source"||fam=="nosource"){ int act=0; for(int x=0;x<L;x++)for(int y=0;y<L;y++){W*o=col(B,x,y);long q=0;int h=0;for(int k=0;k<K;k++)if(abs(k*64+32-Z/2)<t/4){q+=__builtin_popcountll(o[k]^(bgv(t,x,y,0)?~W(0):0));h+=64;} act+=q>0.04*h+3;} printf("%d %.6f %d\n",t,w,act);} else printf("%d %.6f\n",t,w); fflush(stdout); next=stride>1?std::max(t+1.0,t*stride):t+1; if(w>0.4&&!f)break; } }
 if(f)fclose(f); }
