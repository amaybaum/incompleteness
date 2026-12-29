// can ANY drive of the healthy outer slice bring the disturbed device back? BFS over (M,M',D'), dead arm blank
#include <bits/stdc++.h>
using namespace std;typedef unsigned long long U;static unsigned short Ev[65536],Od[65536],Sp[512];
int F(int a,int b){return (Ev[a]&Od[b])|(Od[a]&Ev[b]);}
unordered_map<int,vector<int>> memo;vector<int>&A(int s){int key=Ev[s]<<9|Od[s];auto it=memo.find(key);if(it!=memo.end())return it->second;vector<char>h(512);for(int e=0;e<65536;e++)h[F(s,e)]=1;auto&v=memo[key];for(int i=0;i<512;i++)if(h[i])v.push_back(i);return v;}
int main(){for(int a=0;a<65536;a++)for(int i=0;i<9;i++){int y=i/3,z=i%3,E=1<<(4*y+z)|1<<(4*y+z+5),O=1<<(4*y+z+1)|1<<(4*y+z+4);if((a&E)==E)Ev[a]|=1<<i;if((a&O)==O)Od[a]|=1<<i;if(a<512&&(a>>i&1))Sp[a]^=E|O;}
 U homes[2]={0x0365ull|0x0536ull<<16|0xCA53ull<<32,0x0C6Aull|0x0AC6ull<<16|0x35ACull<<32};
 for(U home:homes){int back=0,cut=0,canfire=0;size_t mx=0;for(int b=0;b<48;b++){U s=home^(1ull<<b);unordered_set<U> seen{s};vector<U> q{s};bool ok=0;int fires=0;size_t i=0;
   for(;i<q.size()&&!ok;i++){int m=q[i]&65535,n=q[i]>>16&65535,d=q[i]>>32;int a=F(m,n),g=F(n,d);fires+=a>>4&1;for(int f:A(d)){U z=(U)Sp[a]|(U)Sp[a^g]<<16|(U)Sp[g^f]<<32;if(z==home){ok=1;break;}if(seen.insert(z).second)q.push_back(z);}}
   if(ok)back++;else{cut++;canfire+=fires>0;mx=max(mx,q.size());printf(" %d:%d(%zu states,%d firing)",b/16+1,b%16,q.size(),fires);}}
  printf("\nof 48 flips (M,M',D'): some drive brings home %d, no drive ever %d (largest reachable set %zu)\n",back,cut,mx);}
}
