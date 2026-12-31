// least |l|+|l*u| over nonzero l, u = squares mod p including 0 (circulant). usage: dist p wmax
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <algorithm>
typedef unsigned __int128 B; typedef unsigned long long L;
int p; B mask; B rot(B x,int k){k%=p; return k? ((x<<k)|(x>>(p-k)))&mask : x;}
int pc(B x){return __builtin_popcountll((L)x)+__builtin_popcountll((L)(x>>64));}
int best; std::vector<int> bl;
void rec(const std::vector<B>&r,int start,int left,B acc,int w,std::vector<int>&c){
  if(w){int t=w+pc(acc); if(t<best){best=t;bl=c;}}
  if(!left)return;
  for(int i=start;i<p;i++){c.push_back(i);rec(r,i+1,left-1,acc^r[i],w+1,c);c.pop_back();}
}
int main(int a,char**v){p=atoi(v[1]);int wm=atoi(v[2]);mask=(((B)1)<<p)-1;
 std::vector<char> sq(p,0); for(int i=0;i<p;i++)sq[i*i%p]=1;
 for(int inv=0;inv<2;inv++){ B u=0; for(int d=0;d<p;d++) if(d==0||(sq[d]!=inv)) u|=((B)1)<<d;
  std::vector<B> r; for(int s=0;s<p;s++) r.push_back(rot(u,s));
  best=1000; std::vector<int> c{0}; rec(r,1,wm-1,r[0],1,c); // l contains 0 wlog
  printf("p=%d side=%d wmax=%d least=%d l=",p,inv,wm,best); for(int x:bl)printf("%d ",x); puts("");}
}
