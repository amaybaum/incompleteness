// two linked voters, raw rule q=2 on the stripes, 64 worlds at once. first voter at column (0,0), second at (0,-2).
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <cstring>
#include <map>
#include <tuple>
using namespace std; typedef uint64_t u;
const int H=11,L=2*H+1,ZH=100,Z=2*ZH+1,T0=12;
typedef vector<u> G; inline int id(int x,int y,int z){return ((x+H)*L+(y+H))*Z+z+ZH;}
inline u bg(int t,int x,int y){return ((t/2+x+y+64)%2)?~0ull:0;}
void step(G&a,const G&b,int t){ // a <- next
 for(int i=0;i<L;i++)for(int j=0;j<L;j++){ u*A=&a[(i*L+j)*Z]; const u*B=&b[(i*L+j)*Z]; u g=bg(t,i-H,j-H);
  if(!i||!j||i==L-1||j==L-1){for(int k=0;k<Z;k++)A[k]=g;continue;}
  const u*p=B+L*Z,*q=B-L*Z,*r=B+Z,*s=B-Z; 
  for(int k=1;k<Z-1;k++){u e=p[k],f=q[k],h=r[k],m=s[k],n=B[k+1],o=B[k-1];
   u s1=e^f^h,c1=(e&f)|(h&(e^f)),s2=m^n^o,c2=(m&n)|(o&(m^n)); u b0=s1^s2,k0=s1&s2; u b1=c1^c2^k0,b2=(c1&c2)|(k0&(c1^c2));
   A[k]^= (b1&~b2)|(b2&~b1&~b0); } // sum 2,3 or 4
  A[0]=A[Z-1]=g;}}
struct Sig{int x,y,d,h,T;}; // direction d, at height h at tick T
struct F{int x,y,z,t;};
int main(int c,char**v){ int d0=atoi(v[1]),d1=atoi(v[2]),R=atoi(v[3]); // R radius of columns
 for(int d=d0;d<=d1;d++){
  Sig s1[4]={{1,0,1,0,T0},{-1,0,1,0,T0},{0,1,-1,0,T0},{0,-1,-1,0,T0}};
  int T2=T0+2+d; Sig s2[3]={{0,-3,1,d,T2},{1,-2,-1,d,T2},{-1,-2,-1,d,T2}}; // third is the helper, always there
  vector<F> fl; fl.push_back({99,0,0,0});
  for(int x=-R;x<=R;x++)for(int y=-R;y<=R;y++)if(abs(x)+abs(y)<=R)for(int z=-9;z<=9;z++)for(int t=1;t<=T0+3;t++)fl.push_back({x,y,z,t});
  int TR=T2+2+7;
  auto run=[&](int in1,int in2,int second,int from,int Tend,u&strict,u&late,int ox,int oy,int oh,int n){
   G a(L*L*Z),b(L*L*Z); for(int x=-H;x<=H;x++)for(int y=-H;y<=H;y++)for(int z=-ZH;z<=ZH;z++){a[id(x,y,z)]=bg(0,x,y);b[id(x,y,z)]=bg(1,x,y);}
   auto put=[&](Sig s){a[id(s.x,s.y,s.h-s.d*s.T)]^=~0ull;b[id(s.x,s.y,s.h-s.d*(s.T-1))]^=~0ull;};
   if(second<2){for(int i=0;i<4;i++)if(i==3||(in1>>i&1))put(s1[i]);} else if(in1) put({0,-1,1,d,T2});
   if(second)for(int i=0;i<3;i++)if(i==2||(in2>>i&1))put(s2[i]);
   auto flip=[&](G&g,int t){for(int i=0;i<n;i++){F f=fl[from+i];if(f.t==t&&f.x<50)g[id(f.x,f.y,f.z)]^=1ull<<i;}};
   flip(b,1); for(int t=2;t<=Tend;t++){step(a,b,t);swap(a,b);flip(b,t);}
   strict=(b[id(ox,oy,oh)]^bg(Tend,ox,oy))&(a[id(ox,oy,oh-1)]^bg(Tend-1,ox,oy));
   late=(b[id(ox,oy,oh-2)]^bg(Tend,ox,oy))&(a[id(ox,oy,oh-3)]^bg(Tend-1,ox,oy)); };
  long cases=0,f1=0,add=0,addL=0,ghost=0,lost=0,quiet=0; bool okref=true; long net=0,ctl=0,byr[9]={},byt[40]={}; int shown=0; vector<vector<int>> ex; map<tuple<int,int>,long> which;
  for(int in1=0;in1<8;in1++){int w=__builtin_popcount(in1)>=2; vector<u> A,B; 
   for(int in2=0;in2<4;in2++){int e=(w+(in2&1)+(in2>>1&1))>=2;
    for(size_t k=0;k<fl.size();k+=64){int n=min<size_t>(64,fl.size()-k);u m=n==64?~0ull:(1ull<<n)-1,s,l,S,Lt;
     if(in2==0){run(in1,0,false,k,T2,s,l,0,-1,d+0,n);A.push_back(s);B.push_back(l);} s=A[k/64];l=B[k/64];
     // expected height of first output at T2: it left height 0 two ticks late, so it is at d
     run(in1,in2,true,k,TR,S,Lt,-1,-2,d+7,n);
     u CS,CL; run(w,in2,2,k,TR,CS,CL,-1,-2,d+7,n);
     u ok1=w?(s|l):~(s|l), ok2=e?(S|Lt):~(S|Lt), okc=e?(CS|CL):~(CS|CL), st1=w?s:~s;
     if(k==0&&(!(ok1&1)||!((e?S:~S)&1)))okref=false;
     cases+=n; { u nb=ok1&okc&~ok2&m; net+=__builtin_popcountll(nb); ctl+=__builtin_popcountll(~okc&m); for(int i=0;i<n;i++)if(nb>>i&1){F f=fl[k+i]; int r=abs(f.x)+abs(f.y); byr[r]++; byt[f.t]++; if(r<=1&&shown<atoi(v[4])){shown++;ex.push_back({in1,in2,f.x,f.y,f.z,f.t,w,e});}} if(!(okc&1)&&k==0)okref=false;} f1+=__builtin_popcountll(~ok1&m); u bad=ok1&~ok2&m; add+=__builtin_popcountll(bad); addL+=__builtin_popcountll(st1&~ok2&m);
     if(e)lost+=__builtin_popcountll(bad);else ghost+=__builtin_popcountll(bad);
     if(!e)for(int i=0;i<n;i++)if(bad>>i&1)which[{fl[k+i].t-T0,0}]++;
    }}}
  printf("spacing %2d undisturbed right %d runs %ld | first vote wrong %ld | second voter wrong when fed by a clean signal %ld | EXTRA by linking %ld; by distance of the error from the first centre column:",d,okref,cases,f1,ctl,net);
  for(int r=0;r<=R;r++)printf(" %ld",byr[r]); printf("; by tick"); for(int t=1;t<=T0+3;t++)printf(" %ld",byt[t]); puts("");
  for(auto&q:ex){for(int a:q)printf("%d ",a);puts(" <- in1 in2 x y z t first expected");} fflush(stdout);}
}
