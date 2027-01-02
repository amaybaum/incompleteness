// lifetime of the hot block, threshold theta=2% of slots wrong; cold control. fixed before running.
#include "lamp.h"
int main(int c,char**v){int L=atoi(v[1]);int H=atoi(v[2]);double d=atof(v[3]);long T=atol(v[4]);u seed=atoi(v[5]);double th=0.02*2*L*L*H;
 std::vector<std::pair<int,int>>G;for(int i=0;i<L;i++)for(int j=0;j<L;j++)G.push_back({i,j});
 for(int start=1;start>=0;start--){W w;w.init(G,H,1,d/2,seed+start);Rng r{seed*77+5};if(start)for(int k=0;k<w.C;k++)for(int z=1;z<1+H;z++){w.a(k,z)=r();w.b(k,z)=r();}
 int o[64];std::vector<u>g(2*w.C);long life[64];for(auto&x:life)x=-1;int alive=64;double worst=0;long T23=-1,t;double tot=0;long ns=0;long lim=start?T:std::max(T23,T);
 static long tend;if(!start)lim=tend;
 for(t=1;t<=lim&&(alive||!start);t++){for(int k=0;k<w.C;k++){g[2*k]=w.b(k,1);g[2*k+1]=w.b(k,H);}w.step();for(int k=0;k<w.C;k++){w.b(k,0)=g[2*k];w.b(k,H+1)=g[2*k+1];}
  if(t%64==0){w.count(o);int hi=0;for(int i=0;i<64;i++){hi+=o[i]>=th;tot+=o[i];if(start&&life[i]<0&&o[i]<th){life[i]=t;alive--;}}ns++;if(start&&T23<0&&hi*3<128)T23=t;if(!start&&hi/64.>worst)worst=hi/64.;}}
 if(start){tend=std::min(t,T);double m=0,s=0;int cc=0;for(long x:life)if(x>0){m+=x;cc++;}m/=cc?cc:1;for(long x:life)if(x>0)s+=(x-m)*(x-m);s=sqrt(s/(cc>1?cc-1:1));double n=L*L*H;
  printf("L%d H%d d%g n=%g  T(2/3)=%ld mean=%.0f+-%.0f(sd %.0f) died=%d bound=%.0f ratio=%.2f\n",L,H,d,n,T23,m,s/sqrt(cc+1e-9),s,cc,log(24.5*n)/-log1p(-d),T23*-log1p(-d)/log(24.5*n));}
 else printf("   cold: worst fraction of worlds over threshold %.3f, mean density %.4f over %ld ticks\n",worst,tot/64/ns/(2.*L*L*H),lim);fflush(stdout);}}
