// q=2 rule in 3-D, 64 runs at once. Tests the rod array against single and double faults. Written independently of Rod.lean.
#include <cstdio>
#include <cstdint>
#include <vector>
#include <cstdlib>
#include <algorithm>
#include <map>
#include <string>
using namespace std; typedef uint64_t u; typedef vector<u> V;
struct Box{int nx,ny,nz; int id(int x,int y,int z)const{return (x*ny+y)*nz+z;} int n()const{return nx*ny*nz;}};
static inline u f6(u a,u b,u c,u d,u e,u g){ u s1=a^b^c,c1=(a&b)|(c&(a^b)); u s2=d^e^g,c2=(d&e)|(g&(d^e)); u o=s1^s2,k=s1&s2; u t=c1^c2^k, h=(c1&c2)|(k&(c1^c2)); return (t&~h)|(h&~t&~o);} // sum 2,3,4
static void step(const Box&B,V&a,const V&b){ // a<-next ; outside the box = 0 (box is large enough or empty space is sealed)
  int sy=B.nz,sx=B.ny*B.nz;
  for(int x=1;x<B.nx-1;x++)for(int y=1;y<B.ny-1;y++){int i=B.id(x,y,1);for(int z=1;z<B.nz-1;z++,i++) a[i]^=f6(b[i-1],b[i+1],b[i-sy],b[i+sy],b[i-sx],b[i+sx]);}}
struct Fault{int n,x,y,z;}; // tick n: cell flipped in slice n just after it is formed (n=-1,0: preparation)
int main(int c,char**v){
  string mode=v[1]; int L=atoi(v[2]), W=atoi(v[3]), copies=atoi(v[4]); int far=c>5?atoi(v[5]):0;
  int T=3*L-18, m=3; Box B{W*copies+2*m,2*m+5+4,L+2*m+4}; int oy=B.ny/2, oz=m+2; auto cx=[&](int i){return m+W*i+W/2;};
  int mid=copies/2;
  vector<Fault> F; int r=2;
  for(int n=-1;n<=(mode=="pair"?0:T-1);n++)for(int dx=-r;dx<=r;dx++)for(int dy=-r;dy<=r;dy++)for(int z=-3;z<L+3;z++){F.push_back({n,cx(mid)+dx,oy+dy,oz+z});}
  long nf=F.size(); long bad=0,tot=0,badother=0,exactother=0; map<string,pair<long,long>> cls; vector<char> sbad(nf*4,0);
  auto run=[&](int A,int Bb,const vector<vector<Fault>>&fs,u&okmid,u&okoth){
    V a(B.n(),0),b(B.n(),0); for(int i=0;i<copies;i++){for(int z=0;z<L;z++)b[B.id(cx(i),oy,oz+z)]=~0ull; if(A)a[B.id(cx(i),oy,oz+1)]=~0ull; if(Bb)a[B.id(cx(i),oy,oz+L-2)]=~0ull;}
    V ra=a,rb=b; auto hit=[&](int n,V&s){for(size_t l=0;l<fs.size();l++)for(auto&g:fs[l])if(g.n==n)s[B.id(g.x,g.y,g.z)]^=1ull<<l;};
    hit(-1,a);hit(0,b); okmid=okoth=~0ull; int TT=max(T,far);
    for(int t=1;t<=TT;t++){step(B,a,b);swap(a,b);step(B,ra,rb);swap(ra,rb);hit(t,b);
      if(t==T){for(int i=0;i<copies;i++)for(int z=4;z<=L-5;z++)if((z+T)%2==0){u want=(A&&Bb)?0:~0ull; u d=b[B.id(cx(i),oy,oz+z)]^want; if(i==mid)okmid&=~d; }}
      for(int i=0;i<copies;i++)if(i!=mid)for(int x=cx(i)-W/2;x<cx(i)-W/2+W;x++)for(int y=0;y<B.ny;y++)for(int z=0;z<B.nz;z++)okoth&=~(b[B.id(x,y,z)]^rb[B.id(x,y,z)]);
    }};
  if(mode=="single"){
    for(int A=0;A<2;A++)for(int Bb=0;Bb<2;Bb++)for(long s=0;s<nf;s+=64){vector<vector<Fault>> fs;for(long k=s;k<min(nf,s+64);k++)fs.push_back({F[k]});u m1,o1;run(A,Bb,fs,m1,o1);
      for(size_t l=0;l<fs.size();l++){auto g=fs[l][0];bool b=!((m1>>l)&1);tot++;bad+=b;if(!((o1>>l)&1))badother++;int dx=abs(g.x-cx(mid)),dy=abs(g.y-oy),z=g.z-oz;int d=dx+dy;bool in=z>=0&&z<L;
        string k=!in?"beyond the ends":d==0?(string("in rod, n mod 3 = ")+char('0'+((g.n+3)%3))):(string("beside, distance ")+to_string(d)); auto&p=cls[k];p.first+=b;p.second++;}}
    printf("single L=%d W=%d copies=%d T=%d faults=%ld runs=%ld spoil_mid=%ld touch_other=%ld\n",L,W,copies,T,nf,tot,bad,badother);
    for(auto&k:cls)printf("  %-24s %ld / %ld\n",k.first.c_str(),k.second.first,k.second.second);
  } else {
    long np=nf*(nf-1)/2,both=0,emer=0; vector<vector<char>> sb(4,vector<char>(nf));
    for(int q=0;q<4;q++)for(long s=0;s<nf;s+=64){vector<vector<Fault>> fs;for(long k=s;k<min(nf,s+64);k++)fs.push_back({F[k]});u m1,o1;run(q>>1,q&1,fs,m1,o1);for(size_t l=0;l<fs.size();l++)sb[q][s+l]=!((m1>>l)&1);}
    long good=0,heal=0;
    for(int q=0;q<4;q++){vector<vector<Fault>> fs;vector<pair<long,long>> id;auto fl=[&](){if(fs.empty())return;u m1,o1;run(q>>1,q&1,fs,m1,o1);for(size_t l=0;l<fs.size();l++){bool b=!((m1>>l)&1);tot++;bad+=b;if(!((o1>>l)&1))badother++;bool x=sb[q][id[l].first]||sb[q][id[l].second];if(b&&!x)emer++;if(!b&&x)heal++;}fs.clear();id.clear();};
      for(long i=0;i<nf;i++)for(long j=i+1;j<nf;j++){fs.push_back({F[i],F[j]});id.push_back({i,j});if(fs.size()==64)fl();}fl();}
    printf("pair L=%d W=%d copies=%d T=%d cells=%ld runs=%ld spoil_mid=%ld touch_other=%ld harmless_alone_but_bad_together=%ld bad_alone_but_fine_together=%ld\n",L,W,copies,T,nf,tot,bad,badother,emer,heal);
  }
}
