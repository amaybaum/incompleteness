// Line u with random cells (density r, all classes, both slices) at 6<=|z|<=D, then clean.  After everything has passed: how many cores of E stand?
// usage inner2 r D runs seed src(1 with E, 0 without)
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <random>
#include <set>
#include <map>
#include <algorithm>
using namespace std;
int main(int c,char**v){double r=atof(v[1]);int D=atoi(v[2]),B=atoi(v[3]),src=atoi(v[5]);int T=3*D+300,W=D+150;int L=2*W+1,cz=W;mt19937_64 g(atoi(v[4]));bernoulli_distribution d(r);
 set<int> ref;{int l=300,q=150;vector<int>o(l),n(l),m(l);o[q]=1;n[q]=n[q+1]=1;for(int t=0;t<96;t++){for(int z=1;z<l-1;z++)m[z]=o[z]^((n[z-1]+n[z+1])>n[z]);o=n;n=m;if(t>80&&t<=86){int k=0;for(int z=-3;z<=3;z++)k=k*4+o[q+z]*2+n[q+z];ref.insert(k);}}}
 map<int,int> cnt;int settled=0;
 for(int b=0;b<B;b++){vector<char>o(L),n(L);for(int z=0;z<L;z++)if(abs(z-cz)>=6&&abs(z-cz)<=D){o[z]=d(g);n[z]=d(g);}if(src){o[cz]=1;n[cz]=n[cz+1]=1;}
  // absorbing ends: outermost cells copy outgoing movers (window larger than anything that can come back within T-W+D ticks is not needed: ends only emit outward)
  for(int t=0;t<T;t++){char el=n[1],er=n[L-2];for(int z=1;z<L-1;z++)o[z]^=((n[z-1]+n[z+1])>n[z]);swap(o,n);n[0]=el;n[L-1]=er;}
  int k0=0;for(int q=-W+5;q<=W-5;q++){int k=0;for(int z=-3;z<=3;z++)k=k*4+o[cz+q+z]*2+n[cz+q+z];k0+=ref.count(k);}cnt[k0]++;}
 printf("density %g D %d src %d :",r,D,src);for(auto&p:cnt)printf("  %d cores: %d",p.first,p.second);puts("");}
