// Which three-slice halves (wall, s0,s1,s2, drive) can go on for ever with both answers? exact: forward closure from all recurrent two-slice states times 512
#include "tet.hpp"
int main(){init();vector<vector<u>> R(512);for(u q=0;q<512;q++){bitset<512> b;for(u m:SGm)b[F(m,E[q])]=1;for(int i=0;i<512;i++)if(b[i])R[q].push_back(i);}
 // alive analysis: greatest set closed under "has a successor with s0,s1,s2 nonblank" is everything recurrent; do it on the whole 2^27 graph by backward pruning of the image
 size_t N=1u<<27; vector<ul> in(N/64,0),nx(N/64); auto get=[&](vector<ul>&b,size_t i){return b[i>>6]>>(i&63)&1;};auto set1=[&](vector<ul>&b,size_t i){b[i>>6]|=1ull<<(i&63);};
 vector<u> A(1<<18);for(u n=0;n<(1u<<18);n++)A[n]=F(E[n>>9],E[n&511]);
 // image iteration: X0 = image of all; X_{t+1}=image(X_t); blank slices excluded
 auto image=[&](bool all,vector<ul>&out){fill(out.begin(),out.end(),0);size_t c=0;for(u s1=1;s1<512;s1++)for(u s0=1;s0<512;s0++){u a=A[s0<<9|s1];if(!a)continue;ul*w=&in[((size_t)s0<<18|s1<<9)>>6];for(u s2=1;s2<512;s2++){if(!all&&!(w[s2>>6]>>(s2&63)&1))continue;u b=A[s1<<9|s2];u n1=a^b;if(!n1)continue;size_t base=(size_t)a<<18|n1<<9;for(u r:R[s2])if(r!=b)set1(out,base|(b^r));}}
   for(ul x:out)c+=__builtin_popcountll(x);return c;};
 size_t c=image(true,nx);printf("image 1: %zu\n",c);in.swap(nx);size_t last=c;for(int t=2;t<60;t++){c=image(false,nx);in.swap(nx);printf("image %d: %zu\n",t,c);fflush(stdout);if(c==last)break;last=c;}
 vector<u> st;for(size_t i=0;i<N;i++)if(get(in,i))st.push_back(i);
 FILE*f=fopen("rec3.bin","wb");fwrite(st.data(),4,st.size(),f);fclose(f);}
