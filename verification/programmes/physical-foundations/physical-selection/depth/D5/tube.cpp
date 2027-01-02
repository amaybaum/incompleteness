// silent histories: search a prepared tube (w x w cross-section, period p along x) in which a change near one end travels far.
#include <ctime>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <vector>
#include <array>
#include <map>
#include <random>
#include <string>
using namespace std; typedef unsigned char B; typedef vector<int> V;
const int X=64,M=7; struct St{B c[X+2][M][M];};
static St s,q;
static void half(St&s,int w,int par,const B*g){ for(int x=1;x<=X;x++)for(int y=1;y<=w;y++)for(int z=1+((x+y+1+par)&1);z<=w;z+=2){
  int n=s.c[x-1][y][z]+s.c[x+1][y][z]+s.c[x][y-1][z]+s.c[x][y+1][z]+s.c[x][y][z-1]+s.c[x][y][z+1]; s.c[x][y][z]^=g[n];}}
int main(int ac,char**av){ double secs=atof(av[1]); mt19937 g(7); map<vector<int>,vector<string>> cls;
 for(int T=0;T<128;T++){ int f0=T&1,f6=(T>>6)&1; int l0=((T>>1)&1)^f0,l1=((T>>5)&1)^f6; bool vis[4]={0,0,0,0};
  for(int i=0;i<4;i++) if(!vis[i]){ V h; int z=i; do{vis[z]=1;int x=z>>1,y=z&1;h.push_back(y);int n=x^(y?f6:f0);z=2*y+n;}while(z!=i);
   int L=0; for(int c:h)L+=c?l1:l0; if(L)continue; V A; for(int c:h){int m=0;for(int k=0;k<7;k++)if(c?(((T>>(6-k))&1)^f6):(((T>>k)&1)^f0))m|=1<<k;A.push_back(m);} 
   V best=A; for(size_t r=0;r<A.size();r++){V C(A.begin()+r,A.end());C.insert(C.end(),A.begin(),A.begin()+r);if(C<best)best=C;}
   bool cst=true; for(int m:best)if(m!=best[0])cst=false; if(cst)best=V{best[0]};
   string nm="T"; for(int k=0;k<7;k++)if(T>>k&1)nm+=char('0'+k); nm+="/"; for(int c:h)nm+=char('0'+c); cls[best].push_back(nm);} }
 printf("distinct action sequences %zu\n",cls.size());
 for(auto&e:cls){ const V&A=e.first; string an; for(int m:A){for(int k=0;k<7;k++)if(m>>k&1)an+=char('0'+k); an+=m?"|":"-|";}
  double bc=1e9; string how; long tr=0; clock_t t0=clock(); bool any=false; for(int m:A)any|=m!=0;
  if(any) while((clock()-t0)<secs*CLOCKS_PER_SEC){ tr++; int w=1+g()%4; if(w==4)w=5; int p=(g()&1)?2:4; int dens=5+g()%95; B med[4][M][M]; double cost=0; memset(med,0,sizeof med);
    int mirror=g()&1; for(int x=0;x<p;x++)for(int y=1;y<=w;y++)for(int z=1;z<=w;z++){ med[x][y][z]=(int)(g()%100)<dens;} 
    if(mirror) for(int x=0;x<p;x++)for(int y=1;y<=w;y++)for(int z=1;z<=w;z++) med[x][y][z]=med[x][min(y,w+1-y)][min(z,w+1-z)];
    for(int x=0;x<p;x++)for(int y=1;y<=w;y++)for(int z=1;z<=w;z++)cost+=med[x][y][z]; cost/=p; if(cost>=bc||cost==0)continue;
    memset(&s,0,sizeof s); for(int x=1;x<=X;x++)for(int y=1;y<=w;y++)for(int z=1;z<=w;z++)s.c[x][y][z]=med[x%p][y][z];
    q=s; for(int x=1;x<=4;x++)for(int y=1;y<=w;y++)for(int z=1;z<=w;z++)if(g()&1)q.c[x][y][z]^=1; int ph=g()%A.size(); int reach=4; int last=0;
    for(int t=0;t<400;t++){ B gg[7]; for(int k=0;k<7;k++)gg[k]=(A[(ph+t)%A.size()]>>k)&1; half(s,w,t&1,gg);half(q,w,t&1,gg);
      while(reach<X&&memcmp(s.c[reach+1],q.c[reach+1],sizeof s.c[0])){reach++;last=t;} if(reach>=50)break; if(t-last>60)break;}
    if(reach>=50){bc=cost; char b[200]; sprintf(b,"w%d p%d",w,p); how=b; how+=" "; for(int x=0;x<p;x++){for(int y=1;y<=w;y++){for(int z=1;z<=w;z++)how+=char('0'+med[x][y][z]);how+=y<w?",":"";}how+=";";}}
  }
  printf("%-22s n=%2zu cost/len %s %s trials %ld ex %s\n",an.c_str(),e.second.size(),bc<1e8?to_string(bc).substr(0,5).c_str():"none",how.c_str(),tr,e.second[0].c_str()); fflush(stdout);} }
