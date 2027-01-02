// Raw rounded rule, 64 dirt worlds at once, values (not marks).  World kinds: 0 stripes everywhere; 1 rod of 3x4 stripe columns in diagonal layers.
// dirt: 0 everywhere but device; 1 ring of 10 columns clean too; 2 only the two inner columns clean (+device); 3 whole rod clean
// usage tube kind dirt rho T NX seed batches device(0/1) flipD probe   -> life of E ; if flipD>0 instead: share of worlds whose device cells notice a flip
#include <cstdio>
#include <cstdlib>
#include <cstdint>
#include <vector>
#include <random>
#include <algorithm>
#include <cmath>
using namespace std; typedef uint64_t u;
static int NX,NY,Z,T;
static inline u tog(u a,u b,u c,u d,u e,u f){ // 1 iff the number of ones is 2,3,4
  u s1=a^b^c,c1=(a&b)|(c&(a^b)),s2=d^e^f,c2=(d&e)|(f&(d^e));u lo=s1^s2,c3=s1&s2;u two=c1^c2^c3,four=(c1&c2)|(c3&(c1^c2));return (two&~four)|(four&~two&~lo);}
static size_t id(int x,int y,int z){return ((size_t)((x+8*NX)%NX)*NY+((y+8*NY)%NY))*Z+z;}
static int bgv(int kind,int s,int x,int y,int z){ bool rod=x>=-1&&x<=1&&y>=-1&&y<=2; if(kind==0||rod)return (s/2+x+y+400)%2; return (s/2+(x+y+z+4000)/2)%2; }
int main(int c,char**v){int kind=atoi(v[1]),dirt=atoi(v[2]);double rho=atof(v[3]);T=atoi(v[4]);NX=NY=atoi(v[5]);mt19937_64 g(atoi(v[6]));int B=atoi(v[7]),dev=atoi(v[8]),FD=atoi(v[9]);
  Z=2*T+64;int H=Z/2; H-=H%4; int h0=NX/2; (void)h0;
  // reference cores of E, from the clean run in the line picture
  vector<vector<int>> ref; { int l=260,q=130;vector<int>o(l),n(l),m(l);o[q]=1;n[q+1]=1;n[q]=1;for(int s=2;s<100;s++){for(int z=1;z<l-1;z++)m[z]=o[z]^((n[z-1]+n[z+1])>n[z]);o=n;n=m;if(s>=88&&s<94){vector<int>f;for(int z=-3;z<=3;z++){f.push_back(o[q+z]);f.push_back(n[q+z]);}ref.push_back(f);}}}
  int R=min(400,H-20);const int GAP=300;vector<vector<u>> M(7,vector<u>(2*R+1,0));
  double cnt[2][4][3]={},cells[4][3]={},nw[2]={};
  vector<double> life;int cens=0;double noticed=0,tot=0;vector<double> firstn;
  for(int b=0;b<B;b++){
    size_t N=(size_t)NX*NY*Z;vector<u>O(N),C(N);
    auto lx=[&](int i){return i>=NX/2?i-NX:i;};
    for(int s=0;s<2;s++){vector<u>&A=s?C:O;for(int i=0;i<NX;i++)for(int j=0;j<NY;j++)for(int z=0;z<Z;z++)A[id(i,j,z)]=bgv(kind,s,lx(i),lx(j),z-H)?~(u)0:0;
      if(rho>0){double L=log(1-rho),p=0;uniform_real_distribution<double>U(0,1);while(1){p+=1+floor(log(1-U(g))/L);if(p-1>=N*64.0)break;size_t q=(size_t)(p-1);size_t k=q/64;int z=k%Z,j=(k/Z)%NY,i=k/Z/NY;int x=lx(i),y=lx(j);bool rod=x>=-1&&x<=1&&y>=-1&&y<=2,in=x==0&&(y==0||y==1);
         if(rod&&abs(z-H)<=2)continue; if(dirt==1&&rod&&!in)continue; if(dirt==2&&in)continue; if(dirt==3&&rod)continue; A[k]^=(u)1<<(q%64);} } }
    vector<u> dO,dC; if(FD<0){dO=O;dC=C;}
    if(dev){O[id(0,0,H)]^=~(u)0;C[id(0,0,H+1)]^=~(u)0;C[id(0,1,H)]^=~(u)0;}
    vector<u>O2,C2; if(FD>0){O2=O;C2=C;C2[id(0,FD%2?1:0,H-FD)]^=~(u)0;}
    for(auto&m:M)fill(m.begin(),m.end(),0);u seen=0;vector<int>pos(64,0),last(64,1),L(64,-1);u dead=0;
    auto adv=[&](vector<u>&P,vector<u>&Q){for(int i=0;i<NX;i++)for(int j=0;j<NY;j++){u*o=&P[id(i,j,0)];const u*n=&Q[id(i,j,0)],*a=&Q[id(i+1,j,0)],*d=&Q[id(i-1,j,0)],*e=&Q[id(i,j+1,0)],*f=&Q[id(i,j-1,0)];
        #pragma GCC ivdep
        for(int z=1;z<Z-1;z++)o[z]^=tog(n[z-1],n[z+1],a[z],d[z],e[z],f[z]);}swap(P,Q);};
    for(int s=2;s<=T;s++){adv(O,C); if(FD>0){adv(O2,C2);u q=0;for(int y=0;y<2;y++)for(int z=-2;z<=2;z++)q|=C[id(0,y,H+z)]^C2[id(0,y,H+z)];u nw=q&~seen;while(nw){int k=__builtin_ctzll(nw);nw&=nw-1;firstn.push_back(s);}seen|=q;continue;}
      // core seen: 7 heights x 2 slices as in the clean run, and again at the same height six ticks earlier; next sighting within 3 + gap/2 (at most 40) cells, gap at most GAP ticks
      { int cur=s%7,old=(s+1)%7; for(int p=-R;p<=R;p++){u m=0;for(int or_=0;or_<2;or_++)for(auto&r:ref){u q=~(u)0;for(int z=-3;z<=3&&q;z++){int col=((z&1)^or_);
            u a=C[id(0,col,H+p+z)]^(bgv(0,s,0,col,0)?~(u)0:0),o=O[id(0,col^1,H+p+z)]^(bgv(0,s-1,0,col^1,0)?~(u)0:0);q&=(r[(z+3)*2+1]?a:~a)&(r[(z+3)*2]?o:~o);}m|=q;}M[cur][p+R]=m;}
        if(s>9)for(int k=0;k<64;k++)if(!(dead>>k&1)){bool f=false;int span=min(40,3+(s-last[k])/2);for(int e=0;e<=span&&!f;e++)for(int sg=-1;sg<=1&&!f;sg+=2){int p=pos[k]+sg*e;if(abs(p)>R)continue;if((M[cur][p+R]&M[old][p+R])>>k&1){f=true;pos[k]=p;}}
          if(f)last[k]=s;else if(s-last[k]>GAP||s==T){if(s-last[k]>min(GAP,60)){L[k]=last[k];dead|=(u)1<<k;}}} }
      if(!~dead)break;}
    if(FD>0){noticed+=__builtin_popcountll(seen);tot+=64;}
    if(FD<0){ u al=0;for(int k=0;k<64;k++)if(L[k]<0)al|=(u)1<<k;int a=__builtin_popcountll(al);nw[1]+=a;nw[0]+=64-a;
      for(int i=0;i<NX;i++)for(int j=0;j<NY;j++){int x=lx(i),y=lx(j);bool rod=x>=-1&&x<=1&&y>=-1&&y<=2;int cl=rod?(x==0&&(y==0||y==1)?0:1):(x>=-2&&x<=2&&y>=-2&&y<=3)?2:3;
        for(int z=3;z<T;z++)for(int q=-1;q<=1;q+=2){int far=z<T/4?0:z<T/2?1:2;if(b==0)cells[cl][far]+=2;for(int s=0;s<2;s++){u m=(s?dC:dO)[id(i,j,H+q*z)]^(bgv(kind,s,x,y,q*z)?~(u)0:0);cnt[1][cl][far]+=__builtin_popcountll(m&al);cnt[0][cl][far]+=__builtin_popcountll(m&~al);}}}}
    if(FD<=0)for(int k=0;k<64;k++){if(L[k]<0){cens++;life.push_back(1e9);}else life.push_back(L[k]);}
  }
  if(FD>0){sort(firstn.begin(),firstn.end());printf("kind %d dirt %d rho %g D %d T %d dev %d: noticed %.3f of %g worlds, median first tick %.0f\n",kind,dirt,rho,FD,T,dev,noticed/tot,tot,firstn.size()?firstn[firstn.size()/2]:-1);return 0;}
  if(FD<0){printf("survivors of %d ticks: %g of %g, -ln S = %.2f, rho T = %.2f\n",T,nw[1],nw[0]+nw[1],-log(nw[1]/(nw[0]+nw[1])),rho*T);const char*nm[4]={"inner 2 columns","ring of 10","next layer","rest"};
    for(int cl=0;cl<4;cl++){printf("  %-16s start density / rho among survivors:",nm[cl]);for(int f=0;f<3;f++)printf("  %.3f+-%.3f",cnt[1][cl][f]/cells[cl][f]/nw[1]/rho,sqrt(cnt[1][cl][f]+1)/cells[cl][f]/nw[1]/rho);puts("   (heights to T/4, T/2, T)");}}
  sort(life.begin(),life.end());size_t K=life.size();printf("kind %d dirt %d rho %g T %d NX %d seed %s: q10 %.0f q25 %.0f median %.0f q75 %.0f  alive at end %d/%zu  median*rho %.2f\n",kind,dirt,rho,T,NX,v[6],life[K/10],life[K/4],life[K/2],life[K*3/4],cens,K,life[K/2]*rho);
}
