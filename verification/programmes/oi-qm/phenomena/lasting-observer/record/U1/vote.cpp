// repeated majority of three lanes on plain stripes; one lane arbitrarily bad for ever; helper = one mover per period.
// lanes (1,0),(-1,0) up, (0,1) down, helper (0,-1) down, contact (0,0) height 0. columns of the plus are a closed set.
#include "lamp.h"
int main(int c,char**v){int Q=atoi(v[1]),n=atoi(v[2]),runs=atoi(v[3]);int mode=atoi(v[4]);std::vector<std::pair<int,int>>G={{0,0},{1,0},{-1,0},{0,1},{0,-1}};Rng r{(u)Q*1000+n};
 long tot=0,fail=0;int half=Q*(n+2)+4*n+40;long per[3]={0,0,0};
 for(int k=0;k<runs;k++)for(int badlane=0;badlane<3;badlane++){W w;w.init(G,2*half,2,0,1);int z0=half+2;std::vector<u>good(n);u miss=0;
  // slice 0 in A, slice 1 in B: up mover head at z at slice 1, z-1 at slice 0; it reaches height 0 at tick t_j=1+dist
  auto put=[&](int col,int dir,long dist,u m){w.b(col,z0-dir*dist)^=m;w.a(col,z0-dir*(dist+1))^=m;};
  for(int j=0;j<n;j++){good[j]=r();long dist=Q*(j+1);for(int L=0;L<3;L++){int col=L+1,dir=L<2?1:-1;u m=good[j];
     if(L==badlane){if(mode==0)m=r();else if(mode==1)m=good[j];else{ // arbitrary extra movers at any even offset
        for(int o=0;o<Q;o+=2)if(o%4==0)put(col,dir,dist+o-(Q/4)*2+((Q/4)*2%4?2:0),r()&r());continue;}}
     put(col,dir,dist,m);}put(4,-1,dist,~0ULL);}
  // expected contact events
  std::vector<std::vector<char>>ev(64);u last=0,err=0;std::vector<int>N(64,0),next(64,0);
  long T=Q*(n+1)+2*n+6;std::vector<std::vector<long>>got(64);
  for(long t=2;t<=T;t++){w.step();u m=w.b(0,z0);u nw=m&~last;last=m;while(nw){int i=__builtin_ctzll(nw);nw&=nw-1;got[i].push_back(t);}}
  for(int i=0;i<64;i++){std::vector<long>ex;int cnt=0;for(int j=0;j<n;j++)if(good[j]>>i&1){ex.push_back(1+Q*(j+1)+1+2*cnt);cnt++;}tot++;if(ex!=got[i]){fail++;per[badlane]++;}}}
 printf("Q=%d n=%d mode=%d: %ld word sets, wrong %ld (bad lane 0/1/2: %ld %ld %ld)\n",Q,n,mode,tot,fail,per[0],per[1],per[2]);}
