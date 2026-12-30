// box 2x2x3, one half; supply = lines x+y=t-u in planes z=-1..3; exact map box->box over T ticks, all 4096 contents
#include <bits/stdc++.h>
using namespace std; typedef unsigned long long U; typedef U V __attribute__((vector_size(64)));
const int R=22,N=2*R+3,Z=25,z0=11,T=20; static V s[N][N][Z];
int main(int c,char**v){ srand(atoi(v[1])); double lim=atof(v[2]); int B[12][3],nb=0; for(int x=0;x<2;x++)for(int y=0;y<2;y++)for(int z=0;z<3;z++){B[nb][0]=x;B[nb][1]=y;B[nb][2]=z;nb++;}
 int runs=0,one=0,many=0,best=0; map<int,int> hist; int mode=atoi(v[3]),idx=(mode==2?2090:0),sweep=0,D[5]={0};map<int,int> sts; clock_t t0=clock(); set<vector<int>> seen;
 while((clock()-t0)/(double)CLOCKS_PER_SEC<lim){ vector<int> a(5); if(mode!=1){ if(++idx>=3125)break; int q=idx; for(int i=0;i<5;i++){a[i]=q%5-1;q/=5;}} else for(int i=0;i<5;i++){a[i]=rand()%17-1;}
  bool any=false; for(int q:a) any|=q>=0; if(!any||!seen.insert(a).second)continue;
  vector<int> f(4096);
  for(int b=0;b<8;b++){ memset(s,0,sizeof s);
   for(int i=0;i<5;i++)if(a[i]>=0){int z=i-1,u=4+2*(a[i]&3)+(z&1),sx=(a[i]&4)?-1:1,sy=(a[i]&8)?-1:1; for(int t=-1;t<=0;t++)for(int x=-R;x<=R;x++){int y=sy*(t-u-sx*x); if(abs(y)<=R) s[x+R+1][y+R+1][z+z0]=~(V){};}}
   for(int k=0;k<12;k++){V w; for(int l=0;l<8;l++){U m=0; for(int j=0;j<64;j++) if(((b*512+l*64+j)>>k)&1)m|=1ull<<j; w[l]=m;} s[B[k][0]+R+1][B[k][1]+R+1][B[k][2]+z0]=w;}
   // each cell holds one digit of the half; at step t->t+1 update cells with x+y+z+t+1 even
   for(int t=0;t<T;t++){int r=R; for(int x=-r;x<=r;x++)for(int y=-r;y<=r;y++)for(int z=1;z<Z-1;z++) if(((x+y+z-z0+t+1)&1)==0&&abs(x)+abs(y)+abs(z-z0-1)<=T-t+3){V*p=&s[x+R+1][y+R+1][z];
     V n[6]={p[1],p[-1],p[Z],p[-Z],p[N*Z],p[-N*Z]};
     V a1=n[0]^n[1]^n[2],c1=(n[0]&n[1])|(n[2]&(n[0]^n[1])),a2=n[3]^n[4]^n[5],c2=(n[3]&n[4])|(n[5]&(n[3]^n[4]));
     V o=a1^a2,k=a1&a2,tw=c1^c2^k,fo=(c1&c2)|(k&(c1^c2)); // n=o+2tw+4fo ; F: 2,3 or 4
     *p^=(tw&~fo)|(fo&~tw&~o);}}
   for(int k=0;k<12;k++){V w=s[B[k][0]+R+1][B[k][1]+R+1][B[k][2]+z0]; for(int l=0;l<8;l++)for(int j=0;j<64;j++) if(w[l]>>j&1) f[b*512+l*64+j]|=1<<k;}}
  vector<int> g=f; for(int i=0;i<13;i++){vector<int> h(4096); for(int j=0;j<4096;j++)h[j]=g[g[j]]; g=h;}
  set<int> rec(g.begin(),g.end()); int rob=0; int near=0;
  for(int st:rec){bool ok=true;int cyc=st;int mn=12; do{int good=0; for(int k=0;k<12;k++) good+=g[cyc^(1<<k)]==g[cyc]; mn=min(mn,good); cyc=f[cyc];}while(cyc!=st); if(mn==12){rob++;sts[st]++;} near=max(near,mn);}
  runs++; if(rec.size()==1||(rob&&rec.size()<6)){sweep++;printf("few: rec %d rob %d supply",(int)rec.size(),rob);for(int q:a)printf(" %d",q);puts("");} hist[rec.size()]++; if(rob==1)one++; if(rob>1){many++; printf("ROBUST %d supply",rob);for(int q:a)printf(" %d",q);puts("");} best=max(best,near);
 }
 printf("supplies %d; one robust content %d; two or more %d; best repaired flips %d of 12\nrecurrent contents:",runs,one,many,best); for(auto&p:hist)printf(" %d:%d",p.first,p.second); puts(""); printf("supplies that wipe everything to one content: %d; robust contents:",sweep); for(auto&p:sts)printf(" %d:%d",p.first,p.second);puts("");}
