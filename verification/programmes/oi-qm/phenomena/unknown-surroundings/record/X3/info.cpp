// X3 on R7: what a window of clean cells learns about one bit. Raw rounded rule on the full light cone (no side walls): own program.
// info rho T log2batches window(1|9) seed prev gap later : prev = number of earlier unknown bits ahead in the lane (spacing gap), later = unknown bits still to come
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <cmath>
#include <vector>
#include <algorithm>
#include <cstdint>
using namespace std; typedef uint64_t u; const int W=8; struct V{u v[W];};
static u s_[4][W]; static inline u rotl(u x,int k){return x<<k|x>>(64-k);} 
static inline V rnd(){ V r; for(int i=0;i<W;i++){ r.v[i]=s_[0][i]+s_[3][i]; u t=s_[1][i]<<17; s_[2][i]^=s_[0][i]; s_[3][i]^=s_[1][i]; s_[1][i]^=s_[2][i]; s_[0][i]^=s_[3][i]; s_[2][i]^=t; s_[3][i]=rotl(s_[3][i],45);} return r; }
static unsigned RB; static V bern(){ V a; memset(&a,0,sizeof a); int k=__builtin_ctz(RB|1u<<24); for(;k<24;k++){ V r=rnd(); if(RB>>k&1) for(int i=0;i<W;i++)a.v[i]|=r.v[i]; else for(int i=0;i<W;i++)a.v[i]&=r.v[i]; } return a; }
int main(int c,char**A){ double rho=atof(A[1]); int T=atoi(A[2]); long nb=1L<<atoi(A[3]); int nw=atoi(A[4]); u sd=atol(A[5]); int prev=c>6?atoi(A[6]):0,gap=c>7?atoi(A[7]):4,later=c>8?atoi(A[8]):0; RB=(unsigned)lround(rho*(1<<24));
 for(int j=0;j<4;j++)for(int i=0;i<W;i++){ sd+=0x9E3779B97F4A7C15ULL; u z=sd; z=(z^z>>30)*0xBF58476D1CE4E5B9ULL; z=(z^z>>27)*0x94D049BB133111EBULL; s_[j][i]=z^z>>31; }
 int R=T+3,D=2*R+1; auto id=[&](int x,int y,int z){return ((x+R)*D+(y+R))*D+z+R;}; size_t N=(size_t)D*D*D; vector<V> B[2][2]; for(auto&w:B)for(auto&b:w)b.resize(N); int wr=nw==9?1:0;
 auto zd=[&](int z){return z>0?z:z<-1?-1-z:0;}; auto far_=[&](int x,int y,int z){ int a=max(0,abs(x)-wr)+max(0,abs(y)-wr); return a+zd(z);} ; // distance to the window
 struct S{int i,x,y,z;}; vector<S> st[2]; vector<vector<S>> ev(T+1); for(int x=-R+1;x<R;x++)for(int y=-R+1;y<R;y++)for(int z=-R+1;z<R;z++){ for(int s=0;s<2;s++)if(((x+y+z+s)&1)==0&&far_(x,y,z)<=T-s+1)st[s].push_back({id(x,y,z),x,y,z}); for(int t=2;t<=T;t++)if(((x+y+z+t)&1)==0&&far_(x,y,z)<=T-t)ev[t].push_back({id(x,y,z),x,y,z}); }
 auto bg=[&](int t,int x,int y)->u{return ((t>>1)+x+y)&1?~0ULL:0ULL;}; int K=(T-1)*(nw==9?9:1); vector<u> mk(K); for(auto&m:mk)m=rnd().v[0]; bool dir=K<=64; long n=nb*W*64; vector<u> H[2]; H[0].resize(n);H[1].resize(n);
 for(long b=0;b<nb;b++){ vector<V> pv(prev),lt(later); for(auto&v:pv)v=rnd(); for(auto&v:lt)v=rnd();
  for(int s=0;s<2;s++)for(auto&q:st[s]){ V e; memset(&e,0,sizeof e); if(q.z>=1&&!(s==1&&q.x==0&&q.y==0&&q.z==1)&&rho>0)e=bern();
    if(q.x==0&&q.y==0){ int k=q.z-s; if(k>0&&k%gap==0&&k/gap<=prev)for(int i=0;i<W;i++)e.v[i]^=pv[k/gap-1].v[i]; if(k<0&&(-k)%gap==0&&-k/gap<=later)for(int i=0;i<W;i++)e.v[i]^=lt[-k/gap-1].v[i]; }
    u g=bg(s,q.x,q.y); for(int i=0;i<W;i++){ B[0][s][q.i].v[i]=e.v[i]^g; B[1][s][q.i].v[i]=e.v[i]^g^((q.x==0&&q.y==0&&q.z==s)?~0ULL:0ULL);} }
  for(int w=0;w<2;w++){ static V pl[64]; memset(pl,0,sizeof pl); int k=0; vector<V>*o=&B[w][0],*q=&B[w][1];
   for(int t=2;t<=T;t++){ const V*Q=q->data(); V*O=o->data(); for(auto&e:ev[t]){ const V&a=Q[e.i-D*D],&b2=Q[e.i+D*D],&c2=Q[e.i-D],&d=Q[e.i+D],&f=Q[e.i-1],&g=Q[e.i+1]; V&r=O[e.i];
      for(int i=0;i<W;i++){ u l1=a.v[i]^b2.v[i]^c2.v[i],h1=(a.v[i]&b2.v[i])|(c2.v[i]&(a.v[i]^b2.v[i])),l2=d.v[i]^f.v[i]^g.v[i],h2=(d.v[i]&f.v[i])|(g.v[i]&(d.v[i]^f.v[i])),k1=l1&l2,lo=l1^l2,tw=h1^h2^k1,fo=(h1&h2)|(k1&(h1^h2)); r.v[i]^=(tw&~fo)|(fo&~tw&~lo);} }
     swap(o,q); for(int x=-wr;x<=wr;x++)for(int y=-wr;y<=wr;y++){ int z=((x+y+t)&1)?-1:0; V e=(*q)[id(x,y,z)]; u g=bg(t,x,y); for(int i=0;i<W;i++)e.v[i]^=g; if(dir)pl[k++]=e; else{ u M=mk[k++]; for(int j=0;j<64;j++)if(M>>j&1)for(int i=0;i<W;i++)pl[j].v[i]^=e.v[i]; } } }
   for(int l=0;l<W;l++){ u a[64]; for(int i=0;i<64;i++)a[i]=pl[i].v[l]; int j,kk; u m=0xFFFFFFFFULL,t; for(j=32;j;j>>=1,m^=m<<j)for(kk=0;kk<64;kk=((kk|j)+1)&~j){ t=((a[kk]>>j)^a[kk|j])&m; a[kk]^=t<<j; a[kk|j]^=t; } for(int i=0;i<64;i++)H[w][(b*W+l)*64+i]=a[i]; } } }
 double known=0; for(long i=0;i<n;i++)known+=H[0][i]!=H[1][i]; known/=n;
 // held-out decoder (train on first half, Laplace weight 1) and plug-in
 long h=n/2; vector<u> tr[2],te[2]; for(int w=0;w<2;w++){tr[w].assign(H[w].begin(),H[w].begin()+h);te[w].assign(H[w].begin()+h,H[w].end());sort(tr[w].begin(),tr[w].end());sort(te[w].begin(),te[w].end());sort(H[w].begin(),H[w].end());}
 auto cnt=[](vector<u>&a,size_t&i,u k){ while(i<a.size()&&a[i]<k)i++; size_t j=i; while(j<a.size()&&a[j]==k)j++; double r=j-i; i=j; return r; }; double lo=0,ac=0,s2=0;
 for(int w=0;w<2;w++){ size_t i0=0,i1=0,j=0; while(j<te[w].size()){ u k=te[w][j]; double m=cnt(te[w],j,k),a=cnt(tr[0],i0,k),b=cnt(tr[1],i1,k),p=((w?b:a)+1)/(a+b+2),s=1+log2(p); lo+=m*s; s2+=m*s*s; ac+=m*(p>.5?1:p==.5?.5:0);} } lo/=2*h; ac/=2*h; double se=sqrt((s2/(2*h)-lo*lo)/(2*h));
 double hi=0; size_t i=0,j=0,dis=0; while(i<(size_t)n||j<(size_t)n){ u k=min(i<(size_t)n?H[0][i]:~0ULL,j<(size_t)n?H[1][j]:~0ULL); double a=cnt(H[0],i,k),b=cnt(H[1],j,k); if(a+b==0)break; dis++; if(a)hi+=a/(2.*n)*log2(2*a/(a+b)); if(b)hi+=b/(2.*n)*log2(2*b/(a+b)); }
 printf("rho %g T %d window %d earlier bits %d later bits %d gap %d samples %ld: known %.4f | unknown %.4f (se %.4f) .. %.4f | guess right %.4f | histories %zu\n",rho,T,nw,prev,later,gap,n,known,lo,se,hi,ac,dis); }
