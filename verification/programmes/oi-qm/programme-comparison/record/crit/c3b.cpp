// claim 3 (own code): all states of the four inner slices reachable from the original start; can the centre cube go silent -> fire?
#include <bits/stdc++.h>
using namespace std; typedef unsigned long long U;typedef unsigned u;
int EM[9],OM[9],SP[9];u16string dummy; static unsigned short Ev[65536],Od[65536],Sp[512];
int F(int a,int b){return (Ev[a]&Od[b])|(Od[a]&Ev[b]);}
int T(int w,int t){int r=0;for(int b=0;b<16;b++)if(w>>b&1){int y=b/4,z=b%4;if(t&1)y=3-y;if(t&2)z=3-z;r|=1<<(4*y+z);}return r;}
map<int,vector<int>> memo;
vector<int>&A(int s){int key=Ev[s]<<9|Od[s];auto it=memo.find(key);if(it!=memo.end())return it->second;vector<char>h(512);for(int e=0;e<65536;e++)h[F(s,e)]=1;auto&v=memo[key];for(int i=0;i<512;i++)if(h[i])v.push_back(i);return v;}
int main(int c,char**v){
 for(int i=0;i<9;i++){int y=i/3,z=i%3;EM[i]=1<<(4*y+z)|1<<(4*y+z+5);OM[i]=1<<(4*y+z+1)|1<<(4*y+z+4);SP[i]=EM[i]|OM[i];}
 for(int a=0;a<65536;a++)for(int i=0;i<9;i++){if((a&EM[i])==EM[i])Ev[a]|=1<<i;if((a&OM[i])==OM[i])Od[a]|=1<<i;}
 for(int f=0;f<512;f++)for(int i=0;i<9;i++)if(f>>i&1)Sp[f]^=SP[i];
 int C=strtol(v[1],0,16),D=strtol(v[2],0,16),M=strtol(v[3],0,16),t=atoi(v[4]);bool firstC=atoi(v[5]);
 U s0=(U)D|(U)M<<16|(U)T(M,t)<<32|(U)T(D,t)<<48;
 vector<U> q;unordered_map<U,int> id;q.push_back(s0);id[s0]=0;vector<pair<int,int>> ed;U ne=0;size_t cap=6000000;
 for(size_t i=0;i<q.size();i++){U s=q[i];int d=s&65535,m=s>>16&65535,n=s>>32&65535,e=s>>48;
  int b=F(d,m),k=F(m,n),g=F(n,e);U mid=(U)Sp[b^k]<<16|(U)Sp[k^g]<<32;
  vector<int> la=A(d),ra=A(e);if(i==0&&firstC){la={F(C,d)};ra={F(e,T(C,t))};int md=atoi(v[5]); if(atoi(v[5])>=2){if(md==3){ra.clear();for(int p=-1;p<16;p++)ra.push_back(F(e,p<0?T(C,t):T(C,t)^(1<<p)));}la.clear();for(int p=-1;p<16;p++)la.push_back(F(p<0?C:C^(1<<p),d));} }
  int nl=0;for(int x:la){nl++;int nr=0;for(int y:ra){nr++;if(i==0&&atoi(v[5])==3&&nl>1&&nr>1)continue;U z=mid|(U)Sp[x^b]|(U)Sp[y^g]<<48;auto r=id.emplace(z,(int)q.size());if(r.second)q.push_back(z);ed.push_back({(int)i,r.first->second});}}
  if(q.size()>cap){puts("too many");break;}}
 auto out=[&](U s){return F(s>>16&65535,s>>32&65535)>>4&1;};
 U up=0,dn=0,on=0;for(auto s:q)on+=out(s);for(auto&e:ed){int a=out(q[e.first]),b=out(q[e.second]);up+=!a&&b;dn+=a&&!b;}
 // distinct centre states
 set<unsigned> mid;for(auto s:q)mid.insert(s>>16&0xffffffffu);
 // silent states from which firing is reachable
 printf("reachable %zu edges %zu firing states %llu silent->fire %llu fire->silent %llu centre pairs %zu\n",q.size(),ed.size(),on,up,dn,mid.size());
 // steer: two futures: depth of any choice
}
