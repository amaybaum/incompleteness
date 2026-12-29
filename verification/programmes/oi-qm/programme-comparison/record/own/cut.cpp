// After one tick with a single flip in the left check slice: which common, symmetric, message-free drives cut the damaged side at x=-1 for all marks and leave the healthy side alive?
#include "tet.hpp"
typedef array<uint16_t,4> S;            // x=-1,0,1,2 : D M M' D'
S st(const S&s,u l,u r){u a=F(l,s[0]),b=F(s[0],s[1]),c=F(s[1],s[2]),d=F(s[2],s[3]),e=F(s[3],r);return {(uint16_t)E[a^b],(uint16_t)E[b^c],(uint16_t)E[c^d],(uint16_t)E[d^e]};}
int main(){init();const u C=0x9669,D=0x6ff6,M=0x1ff8;
 vector<S> B;set<S> seen;S clean;for(int j=-1;j<16;j++){u c=j<0?C:C^(1u<<j);S s{(uint16_t)D,(uint16_t)M,(uint16_t)mir(M),(uint16_t)mir(D)};s=st(s,c,mir(C));if(j<0)clean=s;else if(seen.insert(s).second)B.push_back(s);}
 printf("marks %zu clean %04X %04X %04X %04X output %d\n",B.size(),clean[0],clean[1],clean[2],clean[3],F(clean[1],clean[2])>>4&1);for(auto&s:B)printf(" %04X",s[0]);puts("");
 // belief search over message-free drives
 typedef vector<S> T;set<T> cur{B};
 for(int t=1;t<=4;t++){map<T,u> nx;map<int,long> cutn;long good=0;set<T> keep;
  for(auto&b:cur)for(u m:SGm){T n;n.reserve(b.size());int cut=0;bool dead=false;for(auto&s:b){S z=st(s,m,mir(m));if(!z[3]||!z[1]||!z[2]){dead=true;break;}cut+=!z[0];n.push_back(z);}
    if(dead)continue;cutn[cut]++;if(nx.emplace(n,m).second){if(cut==(int)b.size()){good++;if(good<=3){printf("tick %d drive %04X all cut; right halves:",t+1,m);set<S> q(n.begin(),n.end());for(auto&z:q)printf(" [%04X %04X %04X]",z[1],z[2],z[3]);puts("");}}}
    if(nx.size()>400000)break;}
  printf("tick %d beliefs %zu -> %zu ; cut counts:",t+1,cur.size(),nx.size());for(auto&p:cutn)printf(" %d:%ld",p.first,p.second);printf(" ; all cut %ld\n",good);
  cur.clear();for(auto&p:nx)if(cur.size()<3000)cur.insert(p.first);if(cur.empty())break;fflush(stdout);}
}
