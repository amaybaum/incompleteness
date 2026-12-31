// raw rule on a prepared exact background; noise on all live cells of the device; lanes isolated outside (outflow exact).
// reading: 1 iff at least 10 % of the 2n slots of the device are wrong. fixed before running.
#include <array>
#include <fstream>
#include "net3.h"
int main(int c,char**v){WALL=c>7?atoi(v[7]):0;int only=c>6?atoi(v[6]):2;std::ifstream f(v[1]);double d=atof(v[2]);long T=atol(v[3]);int K=c>4?atoi(v[4]):1;int sd=c>5?atoi(v[5]):1;BG b;b.read(f);int o[64];size_t n=0;long t23[2]={-1,-1};double fr[2]={0,0},dn[2];
 for(int s=0;s<2;s++){if(only<2&&s!=only)continue;Net w;w.init(b,K,4,d/2,sd*10+s);n=w.noisy.size();if(s)w.fill(sd*91);long st=std::max(16L,T/2000);double m=0;long k=0;for(long t=1;t<=T;t++){w.step();if(t%st==0){w.count(o);int hi=0;for(int i=0;i<64;i++){hi+=o[i]*10>=2*(int)n;m+=o[i];}k++;fr[s]=hi/64.;if(t23[s]<0&&(s?hi*3<128:hi*3>64)){t23[s]=t;if(!s)break;else break;}}}dn[s]=m/k/64/2/n;}
 double B=log(24.5*n)/-log1p(-d);auto S=[&](int s){return t23[s]<0?std::string(">")+std::to_string(T):std::to_string(t23[s]);};long mn=std::min(t23[0]<0?T:t23[0],t23[1]<0?T:t23[1]);
 if(only<2)printf("ONLY%d ",only);printf("%s K%d d=%g n=%zu T0=%s T1=%s bound=%.0f ratio%s%.2f  (dens0 %.3f dens1 %.3f, end frac %.2f %.2f)\n",v[1],K,d,n,S(0).c_str(),S(1).c_str(),B,(t23[0]<0&&t23[1]<0)?">":"=",mn/B,dn[0],dn[1],fr[0],fr[1]);}
