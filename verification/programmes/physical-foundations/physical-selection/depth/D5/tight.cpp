// all subsets of N sites, site 0 included, in ladder rows {0,1} x [0,D]  or line [0,D+1]; raw rule restricted to box (outside never changes: box lemma)
#include <cstdio>
#include <vector>
#include <cstdint>
#include <cstdlib>
using namespace std; typedef uint32_t u;
int W,H; u row; u even0;
// state: rows r0,r1 as bitmasks of width W
struct S{u a,b;};
static inline u upd(u me,u other,u m){ // cells of me toggled when count of ones among left,right,other >=2 (count<=3 here)
  u l=(me<<1)&row,r=me>>1; return me ^ (((l&r)|(l&other)|(r&other))&m);}
S half(S s,int p){ // update cells with parity (x+y)%2==p
  u m0=(p==0)?even0:~even0&row, m1=~m0&row; S n; n.a=upd(s.a,s.b,m0); n.b=H==2?upd(s.b,s.a,m1):0; return n;}
int main(int c,char**v){int D=atoi(v[1]),N=atoi(v[2]);H=atoi(v[3]);W=atoi(v[4]);row=(W==32)?~0u:((1u<<W)-1);even0=0x55555555&row;
 int cells=W*H; uint64_t lim=1ull<<(cells-1); long sols=0,tot=0,capped=0; uint64_t k=(1ull<<(N-1))-1; int shown=0;
 while(k<lim){ uint64_t C=(k<<1)|1; tot++;
  // spanning prefilter: every pair of consecutive columns gap<=2 
  S s0{(u)(C&row),(u)(H==2?(C>>W):0)};
  u occ=s0.a|s0.b; bool ok=true; for(int x=0;x+1<W;x++) if(!((occ>>x)&3)) {ok=false;break;}
  if(ok) for(int p0=0;p0<2;p0++){ S s=s0,q=s0; q.a^=1; S s1=s,q1=q; bool f=false; long t=0; int p=p0;
    do{ s=half(s,p);q=half(q,p);p^=1;t++; if(((s.a^q.a)>>D)&1){f=true;break;} if(t>50000000){capped++;break;} }while(!(p==p0&&s.a==s1.a&&s.b==s1.b&&q.a==q1.a&&q.b==q1.b));
    if(f){sols++; if(shown++<200){printf("  p0=%d t=%ld  row0 ",p0,t);for(int x=0;x<W;x++)putchar('0'+((s0.a>>x)&1));if(H==2){printf(" row1 ");for(int x=0;x<W;x++)putchar('0'+((s0.b>>x)&1));}puts("");}}}
  uint64_t cc=k&-k,r=k+cc; if(!k)break; k=(((r^k)>>2)/cc)|r; }
 printf("D=%d N=%d box %dx%d subsets %ld signals %ld capped %ld\n",D,N,W,H,tot,sols,capped);}
