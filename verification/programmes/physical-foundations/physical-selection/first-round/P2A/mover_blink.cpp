// movers and bounded bodies on uniform (possibly ticking) backgrounds, binary toggle laws, one parity world
#include <bits/stdc++.h>
using namespace std; typedef unsigned long long u64;
int D; const int G=48; static unsigned char cnt[G*G*G]; static unsigned char cur[2][G*G*G];
int off[6];
struct Res{int type; int p; int s[3]; int n;}; // 0 grows/unknown,1 bounded,2 mover
int S; int f(int n){return S>>n&1;}
int idx(int x,int y,int z){return (x*G+y)*G+z;}
void nrm(vector<int>&a,vector<int>&b,int*m){m[0]=m[1]=m[2]=999;for(auto*v:{&a,&b})for(int i:*v){int x=i/G/G,y=i/G%G,z=i%G;m[0]=min(m[0],x);m[1]=min(m[1],y);m[2]=min(m[2],z);}}
// a: older slice, b: current. bg a0(older),a1(cur)
Res run(vector<int> a,vector<int> b,int bg0,int bg1,int T,int maxd,int maxn){
  int N=2*D; map<pair<vector<int>,vector<int>>,array<int,4>> seen; Res r{0,0,{0,0,0},0};
  vector<int> A=a,B=b; sort(A.begin(),A.end());sort(B.begin(),B.end());
  vector<int> touched;
  for(int t=0;t<=T;t++){
    int m[3];nrm(A,B,m); int off0=idx(m[0],m[1],m[2]);
    int M[3]={0,0,0};for(auto*v:{&A,&B})for(int i:*v){M[0]=max(M[0],i/G/G);M[1]=max(M[1],i/G%G);M[2]=max(M[2],i%G);}
    if(M[0]>=G-2||M[1]>=G-2||M[2]>=G-2||m[0]<2||m[1]<2||(D==3&&m[2]<2))return r;
    if(M[0]-m[0]>maxd||M[1]-m[1]>maxd||M[2]-m[2]>maxd||(int)(A.size()+B.size())>maxn)return r;
    // key includes background phase
    vector<int> ka=A,kb=B;for(int&i:ka)i-=off0;for(int&i:kb)i-=off0; ka.push_back(-1-bg0);kb.push_back(-1-bg1);
    auto k=make_pair(ka,kb);auto it=seen.find(k);
    if(it!=seen.end()){auto&q=it->second;r.p=t-q[0];r.s[0]=m[0]-q[1];r.s[1]=m[1]-q[2];r.s[2]=m[2]-q[3];r.n=A.size()+B.size();r.type=(r.s[0]||r.s[1]||r.s[2])?2:1;return r;}
    seen[k]={t,m[0],m[1],m[2]};
    touched.clear();for(int i:B)for(int e=0;e<N;e++){int j=i+off[e];if(!cnt[j]++)touched.push_back(j);}
    int h=f(bg1?N:0); vector<int> C; 
    for(int i:A)cur[0][i]=1;
    for(int j:touched){int n=bg1?N-cnt[j]:cnt[j];int y=(f(n)^h)^cur[0][j];if(y)C.push_back(j);cnt[j]=0;cur[1][j]=1;}
    for(int i:A)if(!cur[1][i])C.push_back(i);
    for(int i:A)cur[0][i]=0;for(int j:touched)cur[1][j]=0;
    sort(C.begin(),C.end()); int nb=bg0^h; bg0=bg1;bg1=nb; A.swap(B);B.swap(C);
  } return r;}
int main(int c,char**v){D=atoi(v[1]);int mode=atoi(v[2]);long NR=atol(v[3]);int T=c>4?atoi(v[4]):40;
  off[0]=G*G;off[1]=-G*G;off[2]=G;off[3]=-G;off[4]=1;off[5]=-1; int N=2*D; mt19937_64 rng(7);
  for(S=0;S<(1<<(N+1));S++){ int rs=0;for(int i=0;i<=N;i++)if(S>>i&1)rs|=1<<(N-i); if(rs<S)continue; if((S&1)||(S>>6&1)||(S>>5&1)||!(S&2))continue;
    int al=f(0)^f(1),be=f(N)^f(N-1);
    // uniform histories (bg0,bg1): 4 starts
    for(int b0=0;b0<2;b0++)for(int b1=0;b1<2;b1++){
      // canonical: skip starts later in the orbit; report orbit
      int x=b0,y=b1;string orb;bool canon=true;bool p0=false,p1=false;do{orb+=char('0'+y);if(y)p1=true;else p0=true;int z=x^f(y?N:0);x=y;y=z;if(x*2+y<b0*2+b1)canon=false;}while(!(x==b0&&y==b1));
      if(!canon)continue; string cls=(p0&&p1&&al!=be)?"mixed":((p1?be:al)?"loud":"silent");
      if(cls!="mixed"&&mode<9)continue;
      map<string,long> mv;long bounded=0,tot=0;string ex;int best=999;
      int P=orb.size(); 
      for(int ph=0;ph<P;ph++){ // start phase
        int s0=b0,s1=b1;for(int i=0;i<ph;i++){int z=s0^f(s1?N:0);s0=s1;s1=z;}
        auto doit=[&](vector<int>&a,vector<int>&b){if(a.empty()&&b.empty())return;tot++;Res r=run(a,b,s0,s1,T,14,140);if(r.type==1)bounded++;if(r.type==2){array<int,3>q={abs(r.s[0]),abs(r.s[1]),abs(r.s[2])};sort(q.rbegin(),q.rend());char bf[80];sprintf(bf,"(%d,%d,%d)/%d",q[0],q[1],q[2],r.p);mv[bf]++;if((int)(a.size()+b.size())<best){best=a.size()+b.size();ex="";for(int i:a)ex+="a("+to_string(i/G/G-20)+","+to_string(i/G%G-20)+","+to_string(i%G-20)+")";for(int i:b)ex+="b("+to_string(i/G/G-20)+","+to_string(i/G%G-20)+","+to_string(i%G-20)+")";ex+=" start bg "+to_string(s0)+to_string(s1);}}};
        if(D==2){int W=4,H=mode==1?5:4;for(long m=1;m<(1L<<(W*H));m++){vector<int>a,b;for(int i=0;i<W*H;i++)if(m>>i&1){int x=20+i%W,y=20+i/W;((x+y)&1?a:b).push_back(idx(x,y,20));}doit(a,b);}}
        else if(mode==0){ // C4v symmetric 3x3xL, L=5: 15 bits
          int L=5;for(long m=1;m<(1L<<(3*L));m++){vector<int>a,b;for(int z=0;z<L;z++)for(int k=0;k<3;k++)if(m>>(3*z+k)&1)for(int x=-1;x<=1;x++)for(int y=-1;y<=1;y++)if(abs(x)+abs(y)==k)((x+y+z+80)&1?a:b).push_back(idx(20+x,20+y,20+z));doit(a,b);}}
        else {for(long m=0;m<NR;m++){vector<int>a,b;int k=1+rng()%8;set<int>s;while((int)s.size()<k){int x=rng()%3,y=rng()%3,z=rng()%4;s.insert(idx(20+x,20+y,20+z));}for(int i:s){int x=i/G/G,y=i/G%G,z=i%G;((x+y+z)&1?a:b).push_back(i);}doit(a,b);}}
      }
      printf("S={");for(int i=0;i<=N;i++)if(S>>i&1)printf("%d",i);printf("} bg %s %s seeds %ld bounded %ld movers",orb.c_str(),cls.c_str(),tot,bounded);for(auto&q:mv)printf(" %s:%ld",q.first.c_str(),q.second);if(ex.size())printf(" | %s",ex.c_str());puts("");fflush(stdout);
    }}
}
