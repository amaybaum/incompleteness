// deviation from the exactly periodic crystal; the world is larger than the light cone
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <vector>
#include <random>
#include <algorithm>
#include <set>
using namespace std; typedef unsigned char u8;
const int W=76,S=2*W; static inline int id(int x,int y,int z){return ((x+W)*S+(y+W))*S+(z+W);}
int L=8,a[3],o; vector<u8> P[2][5]; // unit cell states, tick 0..4, value 0/1 everywhere
int md(int x){return ((x%L)+L)%L;}
u8 F[7]={0,0,1,1,1,0,0};
vector<u8> B[4],s; 
int dist(int x,int y,int z){auto f=[](int v,int n){return v<0?-v:v>=n?v-n+1:0;};return f(x,a[0])+f(y,a[1])+f(z,a[2]);}
struct Fl{int t,x,y,z;};
bool isbox(int x,int y,int z){return x>=0&&x<a[0]&&y>=0&&y<a[1]&&z>=0&&z<a[2];}
void prep(vector<u8>&c0,int only,vector<int>&sw){ // base: crystal c0; optional: single store switched by sw offsets, evolved for 4 ticks
 for(int t=0;t<4;t++)B[t].assign(S*S*S,0);
 vector<u8> c=c0; for(int t=0;t<4;t++){for(int x=-W;x<W;x++)for(int y=-W;y<W;y++)for(int z=-W;z<W;z++)B[t][id(x,y,z)]=c[(md(x)*L+md(y))*L+md(z)];
  vector<u8> d=c;for(int x=0;x<L;x++)for(int y=0;y<L;y++)for(int z=0;z<L;z++)if((x+y+z+t+o)&1){auto g=[&](int i,int j,int k){return c[(md(i)*L+md(j))*L+md(k)];};
    d[(x*L+y)*L+z]^=F[g(x-1,y,z)+g(x+1,y,z)+g(x,y-1,z)+g(x,y+1,z)+g(x,y,z-1)+g(x,y,z+1)];}
  c=d;}
 printf(" crystal returns after 4 ticks: %s\n",c==c0?"yes":"NO");
 if(only){ // evolve one switched store in this crystal, 4 ticks, small region
  vector<u8> u=B[0];for(int k:sw)u[k]^=1; vector<u8> u0=u; vector<vector<u8>> K={u};
  for(int t=0;t<4;t++){vector<u8> v=B[(t+1)%4];for(int x=-18;x<18;x++)for(int y=-18;y<18;y++)for(int z=-18;z<18;z++)v[id(x,y,z)]=u[id(x,y,z)];for(int x=-18;x<18;x++)for(int y=-18;y<18;y++)for(int z=-18;z<18;z++)if((x+y+z+t+o)&1){int i=id(x,y,z);v[i]^=F[u[i-1]+u[i+1]+u[i-S]+u[i+S]+u[i-S*S]+u[i+S*S]];}u=v;K.push_back(u);}
  int far=0;for(int t=0;t<4;t++)for(int x=-20;x<20;x++)for(int y=-20;y<20;y++)for(int z=-20;z<20;z++)if(K[t][id(x,y,z)]!=B[t][id(x,y,z)])far=max(far,dist(x,y,z));
  printf(" one switched store returns after 4 ticks: %s, A/B difference reaches distance %d\n",K[4]==u0?"yes":"NO",far); for(int t=0;t<4;t++)B[t]=K[t];}
}
struct Rep{int wrong,near,all,in,out;int lo[3],hi[3];};
vector<Rep> run(vector<Fl> fl,int R,vector<int>*last=0){
 sort(fl.begin(),fl.end(),[](const Fl&p,const Fl&q){return p.t<q.t;});
 vector<Rep> res; s=B[fl[0].t%4]; int lo[3]={999,999,999},hi[3]={-999,-999,-999}; size_t k=0; vector<pair<int,u8>> ch;
 for(int t=fl[0].t;;t++){
  if(t%4==0&&t>fl[0].t){Rep r;memset(&r,0,sizeof r);r.in=999;r.out=-1;for(int i=0;i<3;i++){r.lo[i]=999;r.hi[i]=-999;}if(last)last->clear();
   for(int x=lo[0];x<=hi[0];x++)for(int y=lo[1];y<=hi[1];y++)for(int z=lo[2];z<=hi[2];z++){int i=id(x,y,z);if(s[i]!=B[0][i]){int d=dist(x,y,z);r.all++;r.near+=d<=12;r.wrong+=d==0;r.in=min(r.in,d);r.out=max(r.out,d);int c[3]={x,y,z};for(int q=0;q<3;q++){r.lo[q]=min(r.lo[q],c[q]);r.hi[q]=max(r.hi[q],c[q]);}if(last)last->push_back(i);}}
   while((int)res.size()<t/4-1)res.push_back(r); res.push_back(r); // index = round end-1
   for(int q=0;q<3;q++){lo[q]=r.lo[q];hi[q]=r.hi[q];}
   if(t/4>=R)return res;}
  for(;k<fl.size()&&fl[k].t==t;k++){s[id(fl[k].x,fl[k].y,fl[k].z)]^=1;int c[3]={fl[k].x,fl[k].y,fl[k].z};for(int q=0;q<3;q++){lo[q]=min(lo[q],c[q]);hi[q]=max(hi[q],c[q]);}}
  for(int q=0;q<3;q++){lo[q]--;hi[q]++;if(lo[q]<=-W||hi[q]>=W-1){puts("WORLD TOO SMALL");exit(1);}}
  // outside [lo,hi] everything follows the base; inside compute, then bring the shell of the box to the base at t+1
  ch.clear(); const vector<u8>&b1=B[(t+1)%4];
  for(int x=lo[0];x<=hi[0];x++)for(int y=lo[1];y<=hi[1];y++)for(int z=lo[2];z<=hi[2];z++)if((x+y+z+t+o)&1){int i=id(x,y,z);u8 v=s[i]^F[s[i-1]+s[i+1]+s[i-S]+s[i+S]+s[i-S*S]+s[i+S*S]];ch.push_back({i,v});}
  // cells outside but neighbouring next step's region need base values of t+1
  for(int x=lo[0]-2;x<=hi[0]+2;x++)for(int y=lo[1]-2;y<=hi[1]+2;y++){bool in=x>=lo[0]&&x<=hi[0]&&y>=lo[1]&&y<=hi[1];for(int z=lo[2]-2;z<=hi[2]+2;z++){if(in&&z==lo[2])z=hi[2]+1; if(x<-W||y<-W||z<-W||x>=W||y>=W||z>=W)continue;int i=id(x,y,z);s[i]=b1[i];}}
  for(auto&c:ch)s[c.first]=c.second;
 }}
int main(int n,char**v){
 FILE*f=fopen(v[1],"r");int cr,na,nb;if(fscanf(f,"%d%d%d%d%d",a,a+1,a+2,&o,&cr)!=5)return 1;L=cr;vector<u8> c(L*L*L,0),cb;vector<int> sw;int x,y,z,m;
 (void)!fscanf(f,"%d",&m);while(m--){(void)!fscanf(f,"%d%d%d",&x,&y,&z);c[(x*L+y)*L+z]=1;}
 (void)!fscanf(f,"%d",&nb);cb=c;bool two=nb>0;if(two){for(x=0;x<a[0];x++)for(y=0;y<a[1];y++)for(z=0;z<a[2];z++)cb[(x*L+y)*L+z]=0;while(nb--){(void)!fscanf(f,"%d%d%d",&x,&y,&z);cb[(x*L+y)*L+z]=1;}
  for(x=0;x<a[0];x++)for(y=0;y<a[1];y++)for(z=0;z<a[2];z++)if(c[(x*L+y)*L+z]!=cb[(x*L+y)*L+z])sw.push_back(id(x,y,z));}
 int R=two?atoi(v[2]):12;
 for(int mode=0;mode<(two?3:1);mode++){
  printf("%s\n",two?(mode==0?"value A everywhere":mode==1?"value B everywhere":"one store B, others A"):"one known state");
  prep(mode==1?cb:c,mode==2,sw); set<vector<int>> shapes; int nf=0; vector<int> badat(R+1,0),shat(R+1,0),nearmax(R+1,0);
  for(int t=0;t<4;t++)for(x=0;x<a[0];x++)for(y=0;y<a[1];y++)for(z=0;z<a[2];z++)if(!((x+y+z+t+o)&1)){
   vector<int> l;auto r=run({{t,x,y,z}},R,&l);shapes.insert(l);nf++;
   for(int k=2;k<=R;k++){badat[k]+=r[k-1].wrong>0;nearmax[k]=max(nearmax[k],r[k-1].near);}
   printf(" t%d (%d,%d,%d) near/all/in-out:",t,x,y,z);for(int k:{2,3,5,8,12})if(k<=R)printf(" r%d %d/%d/%d-%d",k,r[k-1].near,r[k-1].all,r[k-1].in,r[k-1].out);
   auto&q=r[R-1];printf(" | end box x%d..%d y%d..%d z%d..%d\n",q.lo[0],q.hi[0],q.lo[1],q.hi[1],q.lo[2],q.hi[2]);}
  printf(" flips %d, store wrong at round end 2..%d:",nf,R);for(int k=2;k<=R;k++)printf(" %d",badat[k]);printf("\n most changed cells within 12:");for(int k=2;k<=R;k++)printf(" %d",nearmax[k]);printf("\n different end states %d\n",(int)shapes.size());
  if(!two){for(int zz:{-8,-16})for(int t=0;t<4;t++)for(x=0;x<2;x++)for(y=0;y<2;y++)if(!((x+y+zz+t+o)&1)){auto r=run({{t,x,y,zz}},8);printf(" flip in copy z=%d t%d (%d,%d): our store wrong at round ends",zz,t,x,y);for(int k=1;k<=8;k++)if(r[k-1].wrong)printf(" %d(%d cells)",k,r[k-1].wrong);puts("");}
   int bs=0,cs=0;for(int t=0;t<4;t++)for(int t2=t;t2<4;t2++)for(int i=0;i<4;i++)for(int j=0;j<4;j++){if(((i/2+i%2+t+o)&1)||((j/2+j%2+t2+o)&1)||(t==t2&&j<=i))continue;auto r=run({{t,i/2,i%2,0},{t2,j/2,j%2,0}},8);cs++;bool b=false;for(int k=2;k<=8;k++)b|=r[k-1].wrong>0;bs+=b;}
   printf(" two flips in the same round: %d cases, store wrong somewhere at round ends 2..8: %d\n",cs,bs);}
  if(!two){mt19937 g(7);int bad2=0,bad3=0,rep=0;const int N=atoi(v[2]);for(int i=0;i<N;i++){int nfl=2+i%2;vector<Fl> fl;for(int j=0;j<nfl;j++){int t,p,q,w;do{t=g()%4;p=g()%a[0];q=g()%a[1];w=g()%a[2];}while((p+q+w+t+o)&1);fl.push_back({j*16+t,p,q,w});}
    auto r=run(fl,16);bool bad=false;for(int k=2;k<=16;k++){bool grace=false;for(auto&h:fl)if(k==h.t/4+1)grace=true;if(!grace&&r[k-1].wrong)bad=true;}(nfl==2?bad2:bad3)+=bad;rep++;}
   printf(" repeated flips, 16 rounds: %d cases, wrong with two flips %d, with three %d\n",rep,bad2,bad3);}
 }}
