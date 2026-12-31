// V3 R3.  A bit leaves upwards at (1,1): signal present (1) or not (0).  Surroundings: 3x3 columns, heights 1..8, two slices = 144 cells, at most 2 of them wrong.
// Window: 9 columns, heights -2..0, slices 12..T.  Exact law of the window's whole history.
#include <cstdio>
#include <cstring>
#include <cstdlib>
#include <cmath>
#include <cstdint>
#include <vector>
#include <unordered_map>
using namespace std; typedef unsigned char u8; const int Zm=130,Z=2*Zm+1; typedef u8 S[5][5][Z];
static void step(S&o,S&n){ for(int x=1;x<4;x++)for(int y=1;y<4;y++)for(int z=1;z<Z-1;z++){ int p=n[x][y][z-1]+n[x][y][z+1],k=n[x-1][y][z]+n[x+1][y][z]+n[x][y-1][z]+n[x][y+1][z]; o[x][y][z]^=(p>k)|(k>=p+3);} }
int main(int c,char**v){ int T=atoi(v[1]); const int N=144; vector<pair<int,int>> env; env.push_back({-1,-1}); for(int i=0;i<N;i++)env.push_back({i,-1}); for(int i=0;i<N;i++)for(int j=0;j<i;j++)env.push_back({i,j});
 vector<uint64_t> h[2]; for(auto&e:env) for(int b=0;b<2;b++){ S A,B; memset(A,0,sizeof A);memset(B,0,sizeof B); if(b){A[2][2][Zm]=1;B[2][2][Zm+1]=1;}
   for(int i:{e.first,e.second}) if(i>=0){ int s=i%2,x=(i/2)%3,y=(i/6)%3,z=i/18+1; (s?B:A)[x+1][y+1][Zm+z]^=1; }
   uint64_t q=1469598103934665603ULL; S*o=&A,*n=&B; for(int t=2;t<=T;t++){ step(*o,*n); swap(o,n); if(t>=12) for(int x=1;x<4;x++)for(int y=1;y<4;y++)for(int z=-2;z<=0;z++){ q^=(*n)[x][y][Zm+z]+2; q*=1099511628211ULL; q^=q>>29; } }
   h[b].push_back(q); }
 auto rep=[&](const char*nm,auto w){ double W=0; for(size_t i=0;i<env.size();i++)W+=w(i); unordered_map<uint64_t,pair<double,double>> d; double kn=0; for(size_t i=0;i<env.size();i++){ double g=w(i)/W; d[h[0][i]].first+=g; d[h[1][i]].second+=g; if(h[0][i]!=h[1][i]) kn+=g; }
   double I=0,tv=0; for(auto&e:d){ double a=e.second.first,b=e.second.second; if(a>0)I+=.5*a*log2(2*a/(a+b)); if(b>0)I+=.5*b*log2(2*b/(a+b)); tv+=fabs(a-b)/2; }
   printf("%-34s returned, surroundings known: %.5f bit; unknown: %.5f bit; best guess right %.4f\n",nm,kn,I,.5+tv/2); };
 auto k=[&](size_t i){ return (env[i].first>=0)+(env[i].second>=0); };
 printf("T=%d\n",T); rep("clean",[&](size_t i){return k(i)==0?1.:0.;}); rep("exactly one wrong cell",[&](size_t i){return k(i)==1?1.:0.;}); rep("exactly two",[&](size_t i){return k(i)==2?1.:0.;});
 for(double r:{.001,.003,.01}) { char s[40]; sprintf(s,"density %.3f (at most two)",r); rep(s,[&](size_t i){return pow(r/(1-r),k(i));}); } }
