// claim 1, base k=2 and k=3 (own code). slice states after one tick are S(g), g 9 bits. trims to states with infinite past and future.
#include <bits/stdc++.h>
using namespace std; typedef unsigned long long U;typedef array<U,8> B;
static unsigned short Ev[65536],Od[65536],Sp[512],FF[512][512];B A[512];
int main(){int EM[9],OM[9];
 for(int i=0;i<9;i++){int y=i/3,z=i%3;EM[i]=1<<(4*y+z)|1<<(4*y+z+5);OM[i]=1<<(4*y+z+1)|1<<(4*y+z+4);}
 for(int a=0;a<65536;a++)for(int i=0;i<9;i++){if((a&EM[i])==EM[i])Ev[a]|=1<<i;if((a&OM[i])==OM[i])Od[a]|=1<<i;}
 for(int f=0;f<512;f++)for(int i=0;i<9;i++)if(f>>i&1)Sp[f]^=EM[i]|OM[i];
 for(int a=0;a<512;a++)for(int b=0;b<512;b++)FF[a][b]=(Ev[Sp[a]]&Od[Sp[b]])|(Od[Sp[a]]&Ev[Sp[b]]);
 set<unsigned> eo;for(int e=0;e<65536;e++)eo.insert(Ev[e]<<9|Od[e]);
 long sa=0;for(int a=0;a<512;a++){A[a]={};int x=Ev[Sp[a]],y=Od[Sp[a]];for(unsigned k:eo){int f=(x&(k&511))|(y&(k>>9));A[a][f>>6]|=1ull<<(f&63);}for(U w:A[a])sa+=__builtin_popcountll(w);}
 printf("distinct source classes %zu, mean choices %.1f\n",eo.size(),sa/512.);
 {ofstream o("tab.bin",ios::binary);o.write((char*)FF,sizeof FF);o.write((char*)A,sizeof A);}
 auto xorperm=[&](const B&b,int v){B r;int hi=v>>6,lo=v&63;for(int i=0;i<8;i++){U w=b[i^hi];
   if(lo&1)w=(w>>1&0x5555555555555555ull)|(w&0x5555555555555555ull)<<1; if(lo&2)w=(w>>2&0x3333333333333333ull)|(w&0x3333333333333333ull)<<2;
   if(lo&4)w=(w>>4&0x0f0f0f0f0f0f0f0full)|(w&0x0f0f0f0f0f0f0f0full)<<4; if(lo&8)w=(w>>8&0x00ff00ff00ff00ffull)|(w&0x00ff00ff00ff00ffull)<<8;
   if(lo&16)w=(w>>16&0x0000ffff0000ffffull)|(w&0x0000ffff0000ffffull)<<16; if(lo&32)w=w>>32|w<<32; r[i]=w;}return r;};
 // k=3 sets: L[g0<<9|g1] = bitset over g2
 vector<B> L(1<<18),N(1<<18);for(auto&b:L)b.fill(~0ull);
 auto cnt=[&](vector<B>&l){U c=0;for(auto&b:l)for(U w:b)c+=__builtin_popcountll(w);return c;};
 U prev=0;
 for(int it=0;it<60;it++){ // forward image intersect
  for(auto&b:N)b.fill(0);
  for(int a=0;a<512;a++)for(int b=0;b<512;b++){B&l=L[a<<9|b];int u=FF[a][b];
    static B acc[512];static bool has[512];vector<int> vs;
    for(int i=0;i<8;i++){U w=l[i];while(w){int c=i<<6|__builtin_ctzll(w);w&=w-1;int v=FF[b][c];if(!has[v]){has[v]=1;acc[v].fill(0);vs.push_back(v);}for(int k=0;k<8;k++)acc[v][k]|=A[c][k];}}
    for(int v:vs){has[v]=0;B p=xorperm(acc[v],v);B&n=N[u<<9|(u^v)];for(int k=0;k<8;k++)n[k]|=p[k];}}
  for(size_t i=0;i<L.size();i++)for(int k=0;k<8;k++)L[i][k]&=N[i][k];
  U c1=cnt(L);
  // backward
  for(int a=0;a<512;a++)for(int b=0;b<512;b++){B&l=L[a<<9|b];int u=FF[a][b];N[a<<9|b]=l;
    int last=-1;B p; static B cache[512];static int st[512];static int stamp=0;stamp++;
    for(int i=0;i<8;i++){U w=l[i];while(w){int bit=__builtin_ctzll(w);int c=i<<6|bit;w&=w-1;int v=FF[b][c];if(st[v]!=stamp){st[v]=stamp;cache[v]=xorperm(L[u<<9|(u^v)],v);}U any=0;for(int k=0;k<8;k++)any|=cache[v][k]&A[c][k];if(!any)N[a<<9|b][i]&=~(1ull<<bit);}}}
  L.swap(N);U c2=cnt(L);printf("k=3 round %d: %llu -> %llu\n",it,c1,c2);fflush(stdout);if(c2==prev)break;prev=c2;}
 ofstream o("L3.bin",ios::binary);o.write((char*)L.data(),L.size()*64);
}
