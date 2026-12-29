// all halves (after at least one tick) from which a good state can be reached by some drive
#include "tet.hpp"
int main(){init();vector<vector<u>> R(512);for(u q=0;q<512;q++){bitset<512> b;for(u m:SGm)b[F(m,E[q])]=1;for(int i=0;i<512;i++)if(b[i])R[q].push_back(i);}
 size_t N=1u<<27;vector<ul> G(N/64,0),I(N/64,0);auto get=[&](vector<ul>&b,size_t i){return b[i>>6]>>(i&63)&1;};auto set1=[&](vector<ul>&b,size_t i){b[i>>6]|=1ull<<(i&63);};
 vector<u> g(3000);FILE*f=fopen("good3.bin","rb");g.resize(fread(g.data(),4,3000,f));fclose(f);for(u k:g)set1(G,k);
 vector<u> A(1<<18);for(u n=0;n<(1u<<18);n++)A[n]=F(E[n>>9],E[n&511]);
 vector<u> st;{for(u s1=1;s1<512;s1++)for(u s0=1;s0<512;s0++){u a=A[s0<<9|s1];if(!a)continue;for(u s2=1;s2<512;s2++){u b=A[s1<<9|s2];u n1=a^b;if(!n1)continue;size_t base=(size_t)a<<18|n1<<9;for(u r:R[s2])if(r!=b)set1(I,base|(b^r));}}}
 for(size_t i=0;i<N;i++)if(get(I,i))st.push_back(i);printf("states after one tick %zu\n",st.size());
 for(int t=1;t<20;t++){size_t add=0,w=0;for(u k:st){if(get(G,k))continue;u s0=k>>18,s1=k>>9&511,s2=k&511,a=A[s0<<9|s1],b=A[s1<<9|s2],n1=a^b;bool h=false;if(a&&n1){size_t base=(size_t)a<<18|n1<<9;bool any=false;for(int j=0;j<8;j++)any|=G[(base>>6)+j]!=0;if(any)for(u r:R[s2])if(get(G,base|(b^r))){h=true;break;}}if(h){set1(G,k);add++;}else st[w++]=k;}st.resize(w);printf("step %d added %zu\n",t,add);if(!add)break;}
 size_t c=0;for(ul x:G)c+=__builtin_popcountll(x);printf("usable halves %zu\n",c);f=fopen("use3.bits","wb");fwrite(G.data(),8,G.size(),f);fclose(f);}
