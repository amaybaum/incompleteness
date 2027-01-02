// repeated two-input gate at an eternal source; raw marks law on stripes, long z window, no approximations inside the light cone
#include <cstdio>
#include <cstdint>
#include <cstring>
#include <cstdlib>
#include <vector>
#include <array>
#include <random>
#include <algorithm>
typedef uint64_t u; const int N=9,WW=14,ZB=64*WW/2; 
struct F{u a[N*N][WW],b[N*N][WW];};
static void set(u*r,int z){z+=ZB;r[z>>6]|=1ull<<(z&63);} static bool get(const u*r,int z){z+=ZB;return r[z>>6]>>(z&63)&1;}
static u Zr[WW];
void step(F&f,F&g){ // g.a=f.b, g.b=new
  memcpy(g.a,f.b,sizeof f.b);
  for(int i=0;i<N*N;i++){int x=i/N,y=i%N;const u*p=y?f.b[i-1]:Zr,*q=y<N-1?f.b[i+1]:Zr,*m=x?f.b[i-N]:Zr,*w=x<N-1?f.b[i+N]:Zr,*v=f.b[i];
    for(int j=0;j<WW;j++){u l=(v[j]<<1)|(j?v[j-1]>>63:0),r=(v[j]>>1)|(j<WW-1?v[j+1]<<63:0);u n1=l^r,n2=l&r;u h1=p[j]^q[j],c1=p[j]&q[j],h2=m[j]^w[j],c2=m[j]&w[j],k0=h1^h2,cc=h1&h2,k1=c1^c2^cc,k2=(c1&c2)|(c1&cc)|(c2&cc);
      u ch=(n1&~(k0|k1|k2))|(n2&~(k1|k2))|(~(n1|n2)&((k0&k1)|k2))|(n1&k2); g.b[i][j]=f.a[i][j]^ch;}}
}
int main(int argc,char**v){
  // stdin: P m  (sl x y z)*m  ex ey nL (x y)*nL
  int P,m,id=0,ngood=0;int NU=atoi(v[1]),Q=atoi(v[2]);
  while(scanf("%d %d",&P,&m)==2){ std::vector<std::array<int,4>> sd(m);for(auto&s:sd)scanf("%d %d %d %d",&s[0],&s[1],&s[2],&s[3]);int ex,ey,nl;scanf("%d %d %d",&ex,&ey,&nl);std::vector<std::array<int,2>> L(nl);for(auto&l:L)scanf("%d %d",&l[0],&l[1]);
    auto I=[](int x,int y){return (x+3)*N+y+3;};
    const int T=60+Q*NU+4*NU+30; static F f,g; static std::vector<F> *U=new std::vector<F>(1);
    // unperturbed final state
    memset(&f,0,sizeof f);for(auto&s:sd)set((s[0]?f.b:f.a)[I(s[1],s[2])],s[3]);for(int t=1;t<T;t++){step(f,g);f=g;} F un=f;
    for(int ia=0;ia<nl;ia++)for(int ic=0;ic<nl;ic++)if(ia!=ic)for(int h=-3;h<=6;h++)for(int ph=0;ph<P;ph+=1){
      int A=I(L[ia][0],L[ia][1]),C=I(L[ic][0],L[ic][1]); int t0=50+ph; // both at height h on slice t0
      int za=h-(t0-1),zc=h+(t0-1); if((L[ia][0]+L[ia][1]+h+t0)&1)continue; if((L[ic][0]+L[ic][1]+h+t0)&1)continue;
      bool ok=true;int fired=0;
      for(int s=0;s<6&&ok;s++){std::mt19937 r(s+1);std::vector<int> x(NU),y(NU);for(int j=0;j<NU;j++){x[j]=r()&1;y[j]=r()&1;if(s==0)x[j]=y[j]=1;}
        memset(&f,0,sizeof f);for(auto&q:sd)set((q[0]?f.b:f.a)[I(q[1],q[2])],q[3]);
        for(int j=0;j<NU;j++){if(x[j]){set(f.b[A],za-Q*j);set(f.a[A],za-1-Q*j);}if(y[j]){set(f.b[C],zc+Q*j);set(f.a[C],zc+1+Q*j);}}
        std::vector<int> hit(NU,0);int E=I(ex,ey);
        for(int t=1;t<T&&ok;t++){bool any=false;int cnt=0;for(int j=0;j<WW;j++)if(f.b[E][j]){any=true;cnt+=__builtin_popcountll(f.b[E][j]);}
          if(any){int j=(t-t0+4)/Q;if(j<0||j>=NU||cnt>1||t<t0){ok=false;break;}hit[j]++;}
          step(f,g);f=g;}
        for(int j=0;j<NU&&ok;j++)if((hit[j]>0)!=(x[j]&&y[j]))ok=false;else fired+=hit[j];
        for(int i=0;i<N*N&&ok;i++)if(i!=A&&i!=C&&(memcmp(f.b[i],un.b[i],sizeof f.b[i])||memcmp(f.a[i],un.a[i],sizeof f.a[i])))ok=false;
      }
      if(ok){ngood++;printf("GOOD id %d P%d seed",id,P);for(auto&s:sd)printf(" (%d;%d,%d,%d)",s[0],s[1],s[2],s[3]);printf(" e %d,%d a(up) %d,%d c(dn) %d,%d h %d ph %d fired %d\n",ex,ey,L[ia][0],L[ia][1],L[ic][0],L[ic][1],h,ph,fired);fflush(stdout);}
    } id++; }
  fprintf(stderr,"cases %d good %d\n",id,ngood);
}
