// quiet vacuum outside a prepared box of side N; region B = bxbxb in the middle, ALL states of B, fixed random apparatus.
// two disjoint parts (x<=lo half, x>=hi half); 64 random parities of each part and each staggered world are kept at tick T.
// distinct 64-bit words for all states => that part determines the complete state.
#include <bits/stdc++.h>
#include <immintrin.h>
using namespace std; typedef __m256i V; typedef uint64_t u64;
int main(int c,char**v){int b=atoi(v[1]),N=atoi(v[2]),T=atoi(v[3]),seed=atoi(v[4]); int M=N+2; auto id=[&](int x,int y,int z){return (x+1)+M*((y+1)+M*(z+1));};
 int n=M*M*M; mt19937_64 R(seed); vector<char> P(n),C(n); vector<int> cells; int o=(N-b)/2; vector<int> bc; vector<array<int,3>> xyz(n);
 for(int z=0;z<N;z++)for(int y=0;y<N;y++)for(int x=0;x<N;x++){int i=id(x,y,z); xyz[i]={x,y,z}; cells.push_back(i);P[i]=R()&1;C[i]=R()&1; if(x>=o&&x<o+b&&y>=o&&y<o+b&&z>=o&&z<o+b) bc.push_back(i);}
 int k=bc.size(); auto par=[&](int i){return (xyz[i][0]+xyz[i][1]+xyz[i][2])&1;};
 // world w: slots (cell,time) with parity(cell)+time = w mod 2.  B has k bits per world: for w, cell i carries newer bit if par==w, else older bit.
 vector<vector<u64>> h[2]; int q=1; u64 tot=1ull<<(k-(c>5?atoi(v[5]):0)); vector<u64> key[2][2]; for(int w=0;w<2;w++)for(int s=0;s<2;s++) key[w][s].resize(tot);
 // read cells: slot newest (tick T) or older (T-1); 64 random slots in each half and world, avoiding B's own cells
 vector<pair<int,int>> rd[2][2]; for(int w=0;w<2;w++)for(int s=0;s<2;s++){vector<pair<int,int>> z; for(int i:cells){int x=xyz[i][0]; bool in=s==0?x<o:x>=o+b; if(!in)continue; for(int a=0;a<2;a++) if(((par(i)+T-a)&1)==w) z.push_back({i,a});} shuffle(z.begin(),z.end(),R); rd[w][s]=z;}
 // the 64 bits kept are 64 random parities of ALL slots of the part (a function of the part's state)
 vector<array<vector<int>,64>> hs(4); for(int w=0;w<2;w++)for(int s=0;s<2;s++)for(int j=0;j<64;j++)for(int i=0;i<(int)rd[w][s].size();i++)if(R()&1)hs[2*w+s][j].push_back(i);
 vector<V> A(n,_mm256_setzero_si256()),B(A),D; V one=_mm256_set1_epi32(-1),zero=_mm256_setzero_si256(); static const u64 pat[6]={0xAAAAAAAAAAAAAAAAull,0xCCCCCCCCCCCCCCCCull,0xF0F0F0F0F0F0F0F0ull,0xFF00FF00FF00FF00ull,0xFFFF0000FFFF0000ull,0xFFFFFFFF00000000ull};
  u64 blocks=tot>256?tot>>8:1; int dx[3]={1,M,M*M};
 for(u64 bl=0;bl<blocks;bl++){ for(int i:cells){A[i]=P[i]?one:zero;B[i]=C[i]?one:zero;}
  for(int j=0;j<k;j++){V x= j<6?_mm256_set1_epi64x(pat[j]): j==6?_mm256_set_epi64x(-1,0,-1,0): j==7?_mm256_set_epi64x(-1,-1,0,0): ((bl>>(j-8))&1?one:zero); A[bc[j]]=B[bc[j]]=x;} // both worlds carry index bits
  for(int t=0;t<T;t++){ for(int i:cells){ V a=B[i-1],q1=B[i+1],r=_mm256_and_si256(a,q1); a=_mm256_xor_si256(a,q1); V bb=r,d=zero; auto add=[&](V q){V r=_mm256_and_si256(a,q);a=_mm256_xor_si256(a,q);V s=_mm256_and_si256(bb,r);bb=_mm256_xor_si256(bb,r);d=_mm256_or_si256(d,s);}; add(B[i-M]);add(B[i+M]);add(B[i-M*M]);add(B[i+M*M]);
     V tg=_mm256_or_si256(_mm256_andnot_si256(d,bb),_mm256_andnot_si256(_mm256_or_si256(a,bb),d)); A[i]=_mm256_xor_si256(A[i],tg);} swap(A,B);} // A older, B newer
  for(int w=0;w<2;w++)for(int s=0;s<2;s++){ u64 m[4][64]; for(int j=0;j<64;j++){u64 y[4]; V acc=zero; for(int i:hs[2*w+s][j]) acc=_mm256_xor_si256(acc, rd[w][s][i].second?A[rd[w][s][i].first]:B[rd[w][s][i].first]); _mm256_storeu_si256((V*)y,acc); for(int l=0;l<4;l++) m[l][j]=y[l];}
    for(int l=0;l<4;l++){ u64*a=m[l]; for(int j=32;j;j>>=1){u64 msk=j==32?0xFFFFFFFFull:j==16?0xFFFF0000FFFFull:j==8?0xFF00FF00FF00FFull:j==4?0x0F0F0F0F0F0F0F0Full:j==2?0x3333333333333333ull:0x5555555555555555ull; for(int p=0;p<64;p=((p|j)+1)&~j){u64 t=((a[p]>>j)^a[p|j])&msk; a[p]^=t<<j; a[p|j]^=t;}} for(int j=0;j<64;j++){u64 ix=bl*256+l*64+j; if(ix<tot) key[w][s][ix]=a[j];}} }
 }
 for(int w=0;w<2;w++)for(int s=0;s<2;s++){ auto&K=key[w][s]; if(c>6){vector<pair<u64,u64>> z(tot);for(u64 i=0;i<tot;i++)z[i]={K[i],i};sort(z.begin(),z.end());int m=0;for(u64 i=1;i<tot&&m<12;i++)if(z[i].first==z[i-1].first){m++;printf("PAIR %d %llu %llu\n",w,(unsigned long long)z[i-1].second,(unsigned long long)z[i].second);}} sort(K.begin(),K.end()); u64 d=unique(K.begin(),K.end())-K.begin(); printf("B=%d^3 box %d^3 T=%d seed %d world %d part %s: %llu states, %llu distinct %s\n",b,N,T,seed,w,s?"right":"left",(unsigned long long)tot,(unsigned long long)d,d==tot?"INJECTIVE":"");}
}
