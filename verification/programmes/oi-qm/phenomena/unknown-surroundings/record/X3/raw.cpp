// raw rounded rule q=2, bit-sliced: X(t+1) = X(t-1) xor [2 <= sum of six neighbours of X(t) <= 4]. a = slice t-1 (overwritten by t+1), b = slice t. Arrays [X][Y][Z][W].
// Border cells (x or y or z at the edge) are set to the stripes at tick t+1. bgv(x,y) = (floor((t+1)/2)+x+y) mod 2.
#include <cstdint>
#include <cstddef>
typedef uint64_t u; extern "C" void step(u*a,const u*b,long X,long Y,long Z,long W,long t1,long z0,long z1){
 const long sz=W,sy=Z*W,sx=Y*Z*W;
 for(long x=0;x<X;x++)for(long y=0;y<Y;y++){ u g=((t1>>1)+x+y)&1?~0ULL:0ULL; u*A=a+x*sx+y*sy; const u*B=b+x*sx+y*sy;
  if(x==0||y==0||x==X-1||y==Y-1){ for(long i=0;i<Z*W;i++)A[i]=g; continue; }
  for(long i=0;i<W;i++){A[i]=g;A[(Z-1)*W+i]=g;}
  long lo=(z0<1?1:z0)*W,hi=(z1>Z-2?Z-2:z1)*W+W;
  #pragma GCC ivdep
  for(long i=lo;i<hi;i++){ u p=B[i-sx],q=B[i+sx],r=B[i-sy],s=B[i+sy],v=B[i-sz],w=B[i+sz];
   u l1=p^q^r,h1=(p&q)|(r&(p^q)),l2=s^v^w,h2=(s&v)|(w&(s^v)),c=l1&l2,lo_=l1^l2,o=h1^h2^c,f=(h1&h2)|(c&(h1^h2)); A[i]^=(o&~f)|(f&~o&~lo_); } } }
