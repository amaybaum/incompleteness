#include "bundle.cpp"
// life4 file d T bit seed samples [lanesNoisyM]
int main(int c,char**v){BG b=rd(v[1]);double d=atof(v[2]);long T=atol(v[3]);int bit=atoi(v[4]);U sd=atoll(v[5]);int S=atoi(v[6]);int LM=c>7?atoi(v[7]):0;Dev D(b,LM?LM:3,LM>0);D.clean();mt19937_64 r(sd*7919+13);
 if(bit)for(int i=0;i<D.N;i++)if(D.dev[i])for(int k=0;k<8;k++){((U*)&D.o[i])[k]=r();((U*)&D.w[i])[k]=r();}
 Noise q(d/2,sd*104729+bit);long st=max(1L,T/S);double B=log(24.5*D.n);vector<int>k;double thr[4]={0.02,0.05,0.10,0.20};vector<long>last(512,0);vector<double>cr(4,-1),pf(4,1),pt(4,0);double lt=0;
 vector<vector<char>>rec;
 for(long t=1;t<=T;t++){D.step();q.hit(D);if(t%st==0){D.count(k);double f[4]={0},m=0;vector<char>R(512);for(int i=0;i<512;i++){m+=k[i];for(int j=0;j<4;j++)f[j]+=k[i]>=thr[j]*2*D.n;R[i]=k[i]>=0.1*2*D.n;}rec.push_back(R);
   int alive=0;for(int j=0;j<4;j++){f[j]/=512;double g=bit?f[j]:1-f[j];if(cr[j]<0&&g<2/3.){cr[j]=lt+(t-lt)*(pf[j]-2/3.)/(pf[j]-g);}pf[j]=g;alive+=cr[j]<0;}lt=t;
   if(c>8)printf("  t*d=%.2f read1: %.3f %.3f %.3f %.3f mean wrong %.4f\n",t*d,f[0],f[1],f[2],f[3],m/512/2/D.n);if(!alive||(bit&&f[2]<0.4))break;}}
 // bootstrap over worlds, rule 10 %
 vector<double>bs;for(int e=0;e<300;e++){vector<int>w(512);for(auto&x:w)x=r()%512;double p0=1;double res=-1;for(size_t s=0;s<rec.size();s++){double g=0;for(int x:w)g+=rec[s][x]==bit;g/=512;if(g<2/3.){res=(s+(p0-2/3.)/(p0-g))*st;break;}p0=g;}bs.push_back(res<0?1e18:res);}sort(bs.begin(),bs.end());
 auto P=[&](double x){static char z[4][32];static int i=0;i=(i+1)%4;if(x<0||x>1e17)sprintf(z[i],">%.2f",T*d);else sprintf(z[i],"%.2f",x*d);return z[i];};
 printf("%s d=%g bit%d seed%llu n=%d bound*d=%.2f | T*d rule10%%: %s [%s,%s]",v[1]+(string(v[1]).find("D")),d,bit,sd,D.n,B,P(cr[2]),P(bs[7]),P(bs[292]));printf(" ratio %.2f",cr[2]<0?-1:cr[2]*d/B);
 printf(" | rules 2/5/20%%: %s %s %s | last correct %.3f\n",P(cr[0]),P(cr[1]),P(cr[3]),pf[2]);}
