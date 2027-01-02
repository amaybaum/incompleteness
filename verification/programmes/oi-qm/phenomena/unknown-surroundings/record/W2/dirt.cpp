// Marks on stripes with wrong cells of density rho in the two start slices; 64 worlds at once; no noise added.  Torus sideways, long z.
// usage: dirt device rho T NX mode D seed batches ; device: 0 AND gate (a=b=1 every 20 ticks), 1 source E ; mode 0 device cells only clean,
// 4: only the ring of 10 columns around A,B clean for |z|<=D (and |z|<=5 of A,B); 1 cube |.|<=D clean, 2 tube of half-length D (columns of the rod -3..3 x -1..3) clean, 3 both slices clean everywhere (control)
#include <cstdio>
#include <cstdlib>
#include <cstdint>
#include <vector>
#include <random>
#include <algorithm>
#include <cmath>
using namespace std; typedef uint64_t u;
int NX,Z,T; size_t id(int x,int y,int z){return ((size_t)((x+4*NX)%NX)*NX+((y+4*NX)%NX))*Z+z;}
static inline u fire(u a,u b,u c,u d,u e,u f){u s1=a^b^c,c1=(a&b)|(c&(a^b)),s2=d^e^f,c2=(d&e)|(f&(d^e)),o=s1^s2,c3=s1&s2;u x=c1^c2^c3,m=(c1&c2)|(c3&(c1^c2));return (x&~m)|(m&~x&~o);}
int main(int c,char**v){int dev=atoi(v[1]);double rho=atof(v[2]);T=atoi(v[3]);NX=atoi(v[4]);int mode=atoi(v[5]),D=atoi(v[6]);mt19937_64 r(atoi(v[7]));int B=atoi(v[8]);
 Z=2*T+60;int cz=Z/2;vector<double> life;int cens=0;
 for(int b=0;b<B;b++){vector<u>o((size_t)NX*NX*Z),n(o.size()),m;
  auto dirt=[&](vector<u>&a){ if(mode==3||rho<=0)return; size_t N=a.size()*64;double L=log(1-rho);double p=0;uniform_real_distribution<double>U(0,1);
    while(1){p+=1+floor(log(1-U(r))/L);if(p-1>=N)break;size_t q=(size_t)(p-1);a[q/64]^=(u)1<<(q%64);} };
  dirt(o);dirt(n);
  auto clean=[&](int x,int y,int z){o[id(x,y,z)]=0;n[id(x,y,z)]=0;};
  for(int x=-3;x<=3;x++)for(int y=-1;y<=3;y++)for(int z=-2;z<=2;z++)clean(x,y,cz+z);
  if(mode==1)for(int x=-D;x<=D;x++)for(int y=-D;y<=D;y++)for(int z=-D;z<=D;z++)if(abs(x)<NX/2&&abs(y)<NX/2&&abs(z)<cz)clean(x,y,cz+z);
  if(mode==2)for(int x=-3;x<=3;x++)for(int y=-1;y<=3;y++)for(int z=-D;z<=D;z++)if(abs(z)<cz)clean(x,y,cz+z);
  if(mode==4){for(int x=-1;x<=1;x++)for(int y=-1;y<=2;y++)for(int z=-min(D,cz-1);z<=min(D,cz-1);z++)if(!(x==0&&(y==0||y==1))||abs(z)<=5)clean(x,y,cz+z);}
  u A=~(u)0; int t1=24,Q=20;
  if(dev==0){int k[6][4]={{0,0,1,0},{0,1,1,-1},{0,1,1,1},{1,1,0,-1},{1,1,1,0},{1,2,1,1}};for(auto&q:k)(q[0]?n:o)[id(q[1],q[2],cz+q[3])]^=A;
   for(int j=0;t1+j*Q+30<T;j++){int z=t1+j*Q;o[id(-2,1,cz-z)]^=A;n[id(-2,1,cz-z+1)]^=A;o[id(-1,2,cz+z)]^=A;n[id(-1,2,cz+z-1)]^=A;}}
  else{o[id(0,0,cz)]^=A;n[id(0,0,cz+1)]^=A;n[id(0,1,cz)]^=A;}
  u dead=0;vector<int>L(64,-1);m=o;
  // tracking of E: core |z-p|<=2 on columns A,B ; reference from the clean run (period 6, two orientations)
  static vector<vector<u>> ref; // [phase 0..5][ (col,z) 10 bits ]
  if(dev==1&&ref.empty()){vector<u>a(2*200),bb(2*200),cc(400);auto I=[&](int k,int z){return k*200+100+z;};a[I(0,0)]=1;bb[I(0,1)]=1;bb[I(1,0)]=1;
    for(int t=2;t<90;t++){for(int k=0;k<2;k++)for(int z=-99;z<99;z++){int w=bb[I(k,z-1)]+bb[I(k,z+1)],h=bb[I(1-k,z)];cc[I(k,z)]=a[I(k,z)]^(u)(w>h);}swap(a,bb);swap(bb,cc);
      if(t>=72&&t<84){vector<u>f;for(int k=0;k<2;k++)for(int z=-2;z<=2;z++)f.push_back(bb[I(k,z)]);ref.push_back(f);}}}
  vector<int> pos(64,0),last(64,0);
  for(int t=1;t<T;t++){ // n is slice t -> slice t+1
   for(int x=0;x<NX;x++)for(int y=0;y<NX;y++){u*O=&o[id(x,y,0)],*N=&n[id(x,y,0)],*a=&n[id(x+1,y,0)],*bb=&n[id(x-1,y,0)],*cc=&n[id(x,y+1,0)],*d=&n[id(x,y-1,0)];
     for(int z=1;z<Z-1;z++)O[z]^=~fire(N[z-1],N[z+1],~a[z],~bb[z],~cc[z],~d[z]);O[0]=O[Z-1]=0;}
   swap(o,n);int s=t+1;
   if(dev==0){u q=n[id(-1,1,cz)];bool w=false;for(int j=0;t1+j*Q+30<T;j++)if(s==t1+j*Q+2*j+1)w=true;u bad=(w?~q:q)&~dead;if(s>T-40)bad=0;
     while(bad){int k=__builtin_ctzll(bad);bad&=bad-1;L[k]=s;dead|=(u)1<<k;}}
   else { for(int k=0;k<64;k++)if(!(dead>>k&1)){bool f=false;for(int e=0;e<=(mode==4?60:6)&&!f;e++)for(int g=-1;g<=1&&!f;g+=2){int p=pos[k]+g*e;if(abs(p)>cz-10)continue;
        for(int or_=0;or_<2&&!f;or_++)for(int ph=0;ph<6&&!f;ph++){if((ph+or_*0+p+s)%2&&0)continue;bool ok=true;
          for(int i=0;i<10&&ok;i++){int col=(i/5)^or_,z=i%5-2;ok=((n[id(0,col,cz+p+z)]>>k&1)==ref[ph][i])&&((o[id(0,col,cz+p+z)]>>k&1)==ref[(ph+5)%6][i]);}
          if(ok){f=true;pos[k]=p;}}}
        if(f)last[k]=s;else if(s-last[k]>(mode==4?600:60)){L[k]=last[k];dead|=(u)1<<k;}}}
   if(!~dead)break;}
  for(int k=0;k<64;k++){if(L[k]<0){cens++;life.push_back(1e18);}else life.push_back(L[k]);}
 }
 sort(life.begin(),life.end());size_t K=life.size();printf("dev %d rho %g T %d NX %d mode %d D %d : q10 %.0f median %.0f q90 %.0f  survived %d/%zu  median*rho %.3f\n",dev,rho,T,NX,mode,D,life[K/10],life[K/2],life[K*9/10],cens,K,life[K/2]*rho);}
