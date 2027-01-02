// Search for junctions of idle rods, q=2, one sublattice. usage: junction px py pz n T1 lim nin arm... ; arm = x,y,z,dir (dir in +x -x +y -y +z -z), first nin arms carry inputs
#include <cstdio>
#include <cstdint>
#include <vector>
#include <cstdlib>
#include <cstring>
#include <algorithm>
#include <random>
#include <map>
#include <string>
#include <array>
#include <ctime>
using namespace std; typedef uint64_t u; 
static inline u f6(u a,u b,u c,u d,u e,u g){ u s1=a^b^c,c1=(a&b)|(c&(a^b)); u s2=d^e^g,c2=(d&e)|(g&(d^e)); u o=s1^s2,k=s1&s2; u t=c1^c2^k, h=(c1&c2)|(k&(c1^c2)); return (t&~h)|(h&~t&~o);}
int val(int t,int n){return ((t+n)%3+3)%3==2?0:1;}
struct Arm{int x,y,z,dx,dy,dz;};
int main(int c,char**v){
  int px=atoi(v[1]),py=atoi(v[2]),pz=atoi(v[3]),n=atoi(v[4]),T=atoi(v[5]); long lim=atol(v[6]); int nin=atoi(v[7]); vector<Arm> arms;
  for(int i=8;i<c;i++){int x,y,z;char s,d;sscanf(v[i],"%d,%d,%d,%c%c",&x,&y,&z,&s,&d);int g=s=='+'?1:-1;arms.push_back({x,y,z,d=='x'?g:0,d=='y'?g:0,d=='z'?g:0});}
  int na=arms.size(); int lo[3]={0,0,0},hi[3]={px-1,py-1,pz-1};
  for(auto&a:arms){int e[3]={a.x+a.dx*n,a.y+a.dy*n,a.z+a.dz*n};for(int k=0;k<3;k++){lo[k]=min(lo[k],e[k]);hi[k]=max(hi[k],e[k]);}}
  // hull closes everything: simulate the bounding box
  int D[3];for(int k=0;k<3;k++)D[k]=hi[k]-lo[k]+3; auto id=[&](int x,int y,int z){return ((x-lo[0]+1)*D[1]+(y-lo[1]+1))*D[2]+(z-lo[2]+1);}; int N=D[0]*D[1]*D[2],sy=D[2],sx=D[1]*D[2];
  auto pr=[&](int x,int y,int z){return (x+y+z+64)&1;};
  int mg=getenv("MARG")?atoi(getenv("MARG")):1000; // MARG<1000: exact contained search: nothing may reach distance MARG from the patch
  auto live=[&](int x,int y,int z){ if(x>=-mg&&x<px+mg&&y>=-mg&&y<py+mg&&z>=-mg&&z<pz+mg)return true; for(auto&a:arms)for(int j=0;j<n;j++)if(x==a.x+a.dx*(j+1)&&y==a.y+a.dy*(j+1)&&z==a.z+a.dz*(j+1))return true; return false;};
  vector<int> upd[2],P;for(int x=lo[0];x<=hi[0];x++)for(int y=lo[1];y<=hi[1];y++)for(int z=lo[2];z<=hi[2];z++)if(live(x,y,z))upd[pr(x,y,z)].push_back(id(x,y,z));
  for(int x=0;x<px;x++)for(int y=0;y<py;y++)for(int z=0;z<pz;z++)P.push_back(id(x,y,z)); int np=P.size();
  // SHELL: cells at distance exactly mg from the patch, off the arms, must stay 0: then the run is exact in infinite empty space
  vector<int> shell[2]; if(mg<1000)for(int q=0;q<2;q++)for(int x=lo[0];x<=hi[0];x++)for(int y=lo[1];y<=hi[1];y++)for(int z=lo[2];z<=hi[2];z++)if(pr(x,y,z)==q&&live(x,y,z)){
    int d=max({-x,x-px+1,-y,y-py+1,-z,z-pz+1}); bool on=false; for(auto&a:arms)for(int j=0;j<n;j++)if(x==a.x+a.dx*(j+1)&&y==a.y+a.dy*(j+1)&&z==a.z+a.dz*(j+1))on=true; if(d==mg&&!on)shell[q].push_back(id(x,y,z));}
  static const u pat[6]={0xAAAAAAAAAAAAAAAAull,0xCCCCCCCCCCCCCCCCull,0xF0F0F0F0F0F0F0F0ull,0xFF00FF00FF00FF00ull,0xFFFF0000FFFF0000ull,0xFFFFFFFF00000000ull};
  mt19937_64 rng(atoi(getenv("SEED")?getenv("SEED"):"5")); long tried=0,quiet=0; map<string,long> tab; map<string,string> ex;
  int nph=1;for(int i=1;i<na;i++)nph*=3;
  int pp=lim?np-0:max(0,np-6); long loops=lim?lim:(1l<<pp);
  for(int par=0;par<2;par++)for(int pc=0;pc<nph;pc++){ vector<int> ph(na,0);{int q=pc;for(int i=1;i<na;i++){ph[i]=q%3;q/=3;}}
    vector<vector<vector<u>>> init(1<<nin); 
    vector<vector<u>> base(1<<nin,vector<u>(N,0)); vector<int> tp(na);
    for(int I=0;I<(1<<nin);I++)for(int i=0;i<na;i++){Arm&a=arms[i]; for(int d=0;d<n;d++){int j=n-1-d;int x=a.x+a.dx*(j+1),y=a.y+a.dy*(j+1),z=a.z+a.dz*(j+1);
        // choose rod time tt (now) = ph+6 or ph+9 with (d+tt) even exactly for cells of the current parity
        int tt=ph[i]+6; bool cur=pr(x,y,z)==par; if(d==0){ } int d0=0,x0=a.x+a.dx*n,y0=a.y+a.dy*n,z0=a.z+a.dz*n; bool c0=pr(x0,y0,z0)==par; if(((tt&1)==0)!=c0)tt+=3; tp[i]=tt;
        int t=cur?tt:tt-1; int v; if(d==0)v=1; else {int A=i<nin&&((I>>i)&1); v=val(t,(A&&d<=(t+4)/3)?1:0);} base[I][id(x,y,z)]=v?~0ull:0; (void)d0;}}
    double tl=getenv("TL")?atof(getenv("TL")):1e9; clock_t c0=clock(); for(long k=0;k<loops;k++){ if((k&255)==0&&double(clock()-c0)/CLOCKS_PER_SEC>tl/(2*nph))break; vector<u> fill(np); for(int i=0;i<np;i++)fill[i]=lim?rng():(i<6?pat[i]:((k>>(i-6))&1?~0ull:0)); tried+=64;
      u ok=~0ull; vector<array<u,3>> dec((1<<nin)*na);
      for(int I=0;I<(1<<nin)&&ok;I++){ vector<u> s=base[I]; for(int i=0;i<np;i++)s[P[i]]=fill[i]; for(int i=0;i<na;i++)dec[I*na+i]={~0ull,~0ull,~0ull};
        for(int t=1;t<=T;t++){ for(int i:upd[(par+t)&1]) s[i]^=f6(s[i-1],s[i+1],s[i-sy],s[i+sy],s[i-sx],s[i+sx]);
          if(mg<1000){u b=0;for(int i:shell[(par+t)&1])b|=s[i];ok&=~b;if(!ok)break;}
          if(I==0){ for(int i=0;i<na;i++){Arm&a=arms[i];for(int j=4;j<n-1;j++){int x=a.x+a.dx*(j+1),y=a.y+a.dy*(j+1),z=a.z+a.dz*(j+1); if(pr(x,y,z)==((par+t)&1)) ok&=~(s[id(x,y,z)]^(val(t+tp[i],0)?~0ull:0));}} if(!ok)break; }
          if(t>T-6) for(int i=0;i<na;i++){Arm&a=arms[i];for(int j=3;j<6;j++){int x=a.x+a.dx*(j+1),y=a.y+a.dy*(j+1),z=a.z+a.dz*(j+1); if(pr(x,y,z)==((par+t)&1)) for(int m=0;m<3;m++) dec[I*na+i][m]&=~(s[id(x,y,z)]^(val(t+tp[i],m)?~0ull:0));}}
        }
        if(I==0)quiet+=__builtin_popcountll(ok);
        for(int i=0;i<na;i++)ok&=dec[I*na+i][0]|dec[I*na+i][1]|dec[I*na+i][2];
      }
      for(u m=ok;m;m&=m-1){int l=__builtin_ctzll(m);string s;for(int i=0;i<na;i++){for(int I=0;I<(1<<nin);I++)for(int q=0;q<3;q++)if((dec[I*na+i][q]>>l)&1){s+=char('0'+q);break;}s+=' ';}
        if(!tab[s]++){string e="par="+to_string(par)+" ph=";for(int q:ph)e+=char('0'+q);e+=" patch=";for(int i=0;i<np;i++)e+=char('0'+((fill[i]>>l)&1));ex[s]=e;}}
    }}
  printf("junction %dx%dx%d arms %d inputs %d n=%d T=%d tried %ld idle %ld clean tables %zu\n",px,py,pz,na,nin,n,T,tried,quiet,tab.size());
  vector<pair<long,string>> o;for(auto&k:tab)o.push_back({k.second,k.first});sort(o.rbegin(),o.rend());int cap=getenv("CAP")?atoi(getenv("CAP")):25;for(auto&k:o){if(cap--==0)break;printf("  %s  x%ld  %s\n",k.second.c_str(),k.first,ex[k.second].c_str());}
}
