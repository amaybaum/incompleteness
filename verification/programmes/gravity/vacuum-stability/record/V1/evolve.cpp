// raw rounded rule on a periodic nx*ny*nz grid. a=older slice, b=newer slice, int32, values 0..q-1 (q=0: unbounded integers)
#include <cstdint>
#include <cstring>
#include <vector>
#include <utility>
static inline int fl3(int m){int k=m+1; return k>=0? k/3 : -((-k+2)/3);}
extern "C" void evolve(int q,int nx,int ny,int nz,int32_t*a,int32_t*b,long steps){
  long N=(long)nx*ny*nz; std::vector<int32_t> tmp; int32_t *A=a,*B=b;
  for(long s=0;s<steps;s++){
    for(int x=0;x<nx;x++){int xp=(x+1)%nx,xm=(x+nx-1)%nx;
      for(int y=0;y<ny;y++){int yp=(y+1)%ny,ym=(y+ny-1)%ny;
        int32_t*o=A+((long)x*ny+y)*nz; int32_t*c=B+((long)x*ny+y)*nz;
        int32_t*p1=B+((long)xp*ny+y)*nz,*p2=B+((long)xm*ny+y)*nz,*p3=B+((long)x*ny+yp)*nz,*p4=B+((long)x*ny+ym)*nz;
        for(int z=0;z<nz;z++){
          int S=p1[z]+p2[z]+p3[z]+p4[z]+c[z+1<nz?z+1:0]+c[z?z-1:nz-1];
          int v; if(q){v=(S+1)/3-o[z]; v%=q; if(v<0)v+=q;} else v=fl3(S)-o[z];
          o[z]=v;}
      }}
    std::swap(A,B);
  }
  if(A!=a){ // odd number of steps: swap contents
    tmp.assign(a,a+N); memcpy(a,b,N*4); memcpy(b,tmp.data(),N*4);}
}
