// raw stripes outside (infinite clean columns, light cone never reaches the ends): device = w x v columns, H heights noisy.
// bit 0: empty; bit 1: fixed start. fraction of worlds with activity >= th in the device cells, at times
#include "lamp.h"
int main(int c,char**v){auto G=shape(v[1]);int H=atoi(v[2]);double d=atof(v[3]);long T=atol(v[4]);int start=atoi(v[5]);int reps=atoi(v[6]);int M=T/2+40; if(start==0)M=atoi(v[7]);
 std::vector<long>times;for(long t=T;t>=64;t/=2)times.push_back(t);std::sort(times.begin(),times.end());std::vector<double>f(times.size(),0),m(times.size(),0);
 for(int r=0;r<reps;r++){W w;w.init(G,H,M,d/2,100*r+start+7);Rng q{(u)r*77+5};if(start)for(int k=0;k<w.C;k++)for(int z=M;z<M+H;z++){w.a(k,z)=q();w.b(k,z)=q();}
  size_t i=0;int o[64],s[64]={0};u hit=0;for(long t=1;t<=T;t++){w.step();if(!start&&t%16==0)hit|=w.wipe();
   if(i<times.size()&&t>times[i]-16){w.count(o);for(int j=0;j<64;j++)s[j]+=o[j];}
   if(i<times.size()&&t==times[i]){for(int j=0;j<64;j++){f[i]+=s[j]>=16*0.1*2*w.C*H;m[i]+=s[j]/16./(2*w.C*H);s[j]=0;}i++;}}}
 printf("G=%s H=%d d=%g start=%d: ",v[1],H,d,start);for(size_t i=0;i<times.size();i++)printf("| %ld: %.3f (%.3f) ",times[i],f[i]/64/reps,m[i]/64/reps);printf("\n");}
