// raw rule X(t+1)=(floor((S+1)/3)-X(t-1)) mod 2 on a torus NX x NY x 64*NW, z packed in words. Own code (O3).
#include <cstdint>
#include <cstring>
#include <vector>
typedef uint64_t u;
extern "C" void evolve(u*P,u*C,int NX,int NY,int NW,int n){
  std::vector<u> up(NX*NY*NW),dn(NX*NY*NW);
  for(int s=0;s<n;s++){
    for(int i=0;i<NX*NY;i++){u*c=C+i*NW,*a=&up[i*NW],*b=&dn[i*NW];
      for(int w=1;w<NW;w++)a[w]=c[w]<<1|c[w-1]>>63; a[0]=c[0]<<1|c[NW-1]>>63;
      for(int w=0;w<NW-1;w++)b[w]=c[w]>>1|c[w+1]<<63; b[NW-1]=c[NW-1]>>1|c[0]<<63;}
    for(int x=0;x<NX;x++)for(int y=0;y<NY;y++){
      u*q=P+(x*NY+y)*NW;
      const u*a=C+(((x+1)%NX)*NY+y)*NW,*b=C+(((x+NX-1)%NX)*NY+y)*NW,*c=C+(x*NY+(y+1)%NY)*NW,*d=C+(x*NY+(y+NY-1)%NY)*NW,*e=&up[(x*NY+y)*NW],*f=&dn[(x*NY+y)*NW];
      for(int w=0;w<NW;w++){
        u p=a[w]^b[w],s1=p^c[w],c1=(a[w]&b[w])|(p&c[w]);
        u r=d[w]^e[w],s2=r^f[w],c2=(d[w]&e[w])|(r&f[w]);
        u s=s1^s2,k=s1&s2,t=c1^c2,b1=t^k,b2=(c1&c2)|(t&k);
        q[w]^=(b1&~b2)|(b2&~b1&~s);}
    }
    u*T=P;P=C;C=T;
  }
  if(n&1){ // results must end in the caller's (P,C) order
    size_t N=(size_t)NX*NY*NW;std::vector<u> t(P,P+N);memcpy(P,C,N*8);memcpy(C,t.data(),N*8);}
}
