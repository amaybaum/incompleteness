// rod2: all single errors, 64 experiments per word (one bit = one experiment). own code. args: T  file(pattern T*5*5*Lz ints)
#include <bits/stdc++.h>
using namespace std; typedef uint64_t u; const int X=13,Y=13; int Z; int P4[4][5][5][4];
int R(int t,int x,int y,int z){x-=4;y-=4;if(x<0||y<0||x>4||y>4)return 0;return P4[((t%4)+4)%4][x][y][((z%4)+4)%4];}
#define I(x,y,z) (((x)*Y+(y))*Z+(z))
void step(vector<u>&p,vector<u>&c){ static vector<u> n; n=p; for(int x=1;x<X-1;x++)for(int y=1;y<Y-1;y++)for(int z=1;z<Z-1;z++){int i=I(x,y,z);
   u a[6]={c[i-1],c[i+1],c[i-Z],c[i+Z],c[i-Y*Z],c[i+Y*Z]};u b0=0,b1=0,b2=0;for(int j=0;j<6;j++){u k=b0&a[j];b0^=a[j];u l=b1&k;b1^=k;b2^=l;} n[i]=p[i]^((b1&~b2)|(b2&~b1&~b0));}
   // open z-ends: keep the exact reference there
   p.swap(c);c.swap(n);}
int main(int ac,char**av){int T=atoi(av[1]);FILE*f=fopen(av[2],"r");for(int i=0;i<400;i++)if(fscanf(f,"%d",&((int*)P4)[i])!=1)return 1;
 Z=2*T+40;Z-=Z%4;int m=Z/2;m-=m%4;
 struct E{int t,x,y,z;};vector<E> es;for(int t=0;t<4;t++)for(int x=2;x<=10;x++)for(int y=2;y<=10;y++)for(int z=0;z<4;z++)es.push_back({t,x,y,z});
 map<string,int> tot;map<string,map<string,int>> byc; map<string,int> msg; vector<string> kind(es.size());
 int fl[3][3];memset(fl,0,sizeof fl);
 for(int mode=0;mode<2;mode++) // mode 1: a mover on the line passes later
 for(int t0=0;t0<4;t0++)for(int b=t0*324;b<(t0+1)*324;b+=62){int e1=min(b+62,(t0+1)*324);
  // bit 62: reference without error, bit 63: spare reference
  vector<u>p(X*Y*Z),c(X*Y*Z);auto fill=[&](vector<u>&v,int t){for(int x=0;x<X;x++)for(int y=0;y<Y;y++)for(int z=0;z<Z;z++)v[I(x,y,z)]=R(t,x,y,z)?~0ull:0;};fill(p,t0-1);fill(c,t0);
  for(int j=b;j<e1;j++)c[I(es[j].x,es[j].y,m+es[j].z)]^=1ull<<(j-b);
  if(mode==1)for(int j=b;j<e1;j++){int par=(es[j].x+es[j].y+es[j].z)&1;int z=m-40;if(((6+6+z)&1)!=par)z++;u q=1ull<<(j-b);c[I(6,6,z)]^=q;p[I(6,6,z-1)]^=q;}
  vector<array<int,4>> mx(64,{0,0,0,0});vector<int> last(64,0),reach(64,0);
  for(int s=1;s<=T;s++){ vector<u> keep; step(p,c); // fix ends
    for(int x=0;x<X;x++)for(int y=0;y<Y;y++)for(int z:{0,Z-1})c[I(x,y,z)]=R(t0+s,x,y,z)?~0ull:0;
    if(mode==0){vector<int>cnt(64,0);for(int x=0;x<X;x++)for(int y=0;y<Y;y++)for(int z=0;z<Z;z++){u v=c[I(x,y,z)]^(R(t0+s,x,y,z)?~0ull:0);while(v){int j=__builtin_ctzll(v);v&=v-1;cnt[j]++;if(abs(z-m)<=12)last[j]=s;reach[j]=max(reach[j],abs(z-m));}}
      for(int j=0;j<64;j++)mx[j][(s-1)*4/T]=max(mx[j][(s-1)*4/T],cnt[j]); if(cnt[63]||cnt[62]){puts("reference broken");return 1;}}}
  if(mode==0)for(int j=b;j<e1;j++){auto&a=mx[j-b];string k=last[j-b]<T-20?"leaves":(a[3]>a[2]+T/60&&a[2]>a[1]+T/60)?"grows":a[3]<=max(a[0],a[1])+2?(reach[j-b]<20?"bounded, stays near":"bounded, stays+leaves"):"other";
     kind[j]=k;tot[k]++;auto&e=es[j];int d=max(abs(e.x-6),abs(e.y-6));string w=d==0?"0 line":d==1?(abs(e.x-6)+abs(e.y-6)==1?"1a beside line":"1b diagonal"):d==2?"2 outer wall":d==3?"3 first empty layer":"4 second empty layer";byc[w][k]++; if(getenv("DET")&&k!="leaves")printf("%d %d %d %d %s %d %d %d %d reach %d\n",e.t,e.x,e.y,e.z,k.c_str(),a[0],a[1],a[2],a[3],reach[j-b]);}
  else {// message check: line content far right, compare with run without mover done in the same pass? store
    // rerun without mover
    vector<u>p0(X*Y*Z),c0(X*Y*Z);fill(p0,t0-1);fill(c0,t0);for(int j=b;j<e1;j++)c0[I(es[j].x,es[j].y,m+es[j].z)]^=1ull<<(j-b);
    for(int s=1;s<=T;s++){step(p0,c0);for(int x=0;x<X;x++)for(int y=0;y<Y;y++)for(int z:{0,Z-1})c0[I(x,y,z)]=R(t0+s,x,y,z)?~0ull:0;}
    for(int j=b;j<e1;j++){u q=1ull<<(j-b);int with=0,wo=0,diff=0,pos=-1;for(int z=m+30;z<Z-1;z++){int i=I(6,6,z);if(c[i]&q){with++;pos=z;}if(c0[i]&q)wo++;if((c[i]^c0[i])&q)diff++;}
      string r=kind[j]+": "+(diff==0?"mover does not get through":(with==1&&wo==0)||with==wo+1? "mover arrives":"output changed, no single mover");msg[r]++;}
  }}
 printf("T=%d errors %zu\n",T,es.size());for(auto&k:tot)printf("  %-24s %d\n",k.first.c_str(),k.second);
 for(auto&w:byc){printf("  %-22s",w.first.c_str());for(auto&k:w.second)printf(" | %s %d",k.first.c_str(),k.second);puts("");}
 puts(" one mover sent along the line, 40 cells behind the error:");for(auto&k:msg)printf("  %-60s %d\n",k.first.c_str(),k.second);}
