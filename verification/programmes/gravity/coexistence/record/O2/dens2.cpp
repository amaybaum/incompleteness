// random errors in the two start slices, raw rule, bit-parallel along z. usage: dens2 LX LY W(64-bit words along z) TMAX seeds
#include <bits/stdc++.h>
using namespace std; typedef unsigned long long u; int X,Y,W;
int main(int ac,char**av){X=atoi(av[1]);Y=atoi(av[2]);W=atoi(av[3]);int T=atoi(av[4]),ns=atoi(av[5]);size_t n=(size_t)X*Y*W;const char*nm[6]={"flat0","stripes","sheets","tiles","bg8x8","bg8x6"};vector<string> G[2];{ifstream a("bg8x8.txt"),b("bg8x6.txt");string l;while(a>>l)G[0].push_back(l);while(b>>l)G[1].push_back(l);}vector<int> ts;for(int a=6;a<ac;a++)ts.push_back(atoi(av[a]));
 printf("torus %dx%dx%d, per cent wrong on the latest slice at ticks",X,Y,64*W);for(int t:ts)printf(" %d",t);puts(" ; one bracket per seed");
 for(int b=0;b<6;b++)for(double d:{.002,.005,.01,.02}){printf("%-8s %.3f ",nm[b],d);for(int sd=1;sd<=ns;sd++){mt19937_64 g(1000*sd+b);uniform_real_distribution<double> U(0,1);vector<u> p(n),c(n),q(n);
   auto s=[&](int x,int y)->int{return b==0?0:b==1?(x+y)&1:b==2?((x%3==0)^(y&1)):b==3?((x%3==0)==(y%3==0)):G[b-4][x%8][y%(b==4?8:6)]-'0';};auto bg=[&](int t,int x,int y)->u{return ((b==0?0:t/2)+s(x,y))&1?~0ull:0;};
   for(int x=0;x<X;x++)for(int y=0;y<Y;y++)for(int w=0;w<W;w++){size_t i=((size_t)x*Y+y)*W+w;u e=0,f=0;for(int k=0;k<64;k++){e|=(u)(U(g)<d)<<k;f|=(u)(U(g)<d)<<k;}p[i]=bg(0,x,y)^e;c[i]=bg(1,x,y)^f;}
   printf("[");for(int t=2;t<=T;t++){for(int x=0;x<X;x++)for(int y=0;y<Y;y++){size_t o=((size_t)x*Y+y)*W;u*A=&c[((size_t)((x+1)%X)*Y+y)*W],*B=&c[((size_t)((x+X-1)%X)*Y+y)*W],*C=&c[((size_t)x*Y+(y+1)%Y)*W],*D=&c[((size_t)x*Y+(y+Y-1)%Y)*W],*E=&c[o];
      for(int w=0;w<W;w++){u a=A[w],bb=B[w],cc=C[w],dd=D[w],e=(E[w]<<1)|(E[(w+W-1)%W]>>63),f=(E[w]>>1)|(E[(w+1)%W]<<63);
        u s1=a^bb^cc,c1=(a&bb)|(cc&(a^bb)),s2=dd^e^f,c2=(dd&e)|(f&(dd^e));u z=s1^s2,k=s1&s2;u o1=c1^c2^k,o2=(c1&c2)|(k&(c1^c2)); // sum=z+2*o1+4*o2
        u r=(o1&~o2)|(o2&~o1&~z);q[o+w]=r^p[o+w];}}
      swap(p,c);swap(c,q); if(find(ts.begin(),ts.end(),t)!=ts.end()){size_t m=0;for(int x=0;x<X;x++)for(int y=0;y<Y;y++)for(int w=0;w<W;w++)m+=__builtin_popcountll(c[((size_t)x*Y+y)*W+w]^bg(t,x,y));printf(" %.2f",100.0*m/(64.0*n));}}
   printf(" ] ");fflush(stdout);}puts("");}}
