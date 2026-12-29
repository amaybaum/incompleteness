#include "l4.h"
int main(int ac,char**av){LAW=atoi(av[1]);int n=atoi(av[2]);long N=1L<<(2*n);int O=500;
 long formed=0,settled=0,work=0,work2=0,workf=0,revbad=0,cone=0,resid[2]={0};long dip=0;
 int Tf=60;
 for(long k=0;k<N;k++){ 
  int out[2][2],out2[2][2]; int isf=0,iss=0;
  for(int e=0;e<2;e++)for(int q=0;q<2;q++){St s;memset(&s,0,sizeof s);
   for(int j=0;j<n;j++){int v=(k>>(2*j))&3; if(j&1)s.p[O+j]=v;else s.c[O+j]=v;}
   /* class: c at sites even(O+j), p at odd. event right carrier in same class: c at even site */
   int m1=O-80, m2=m1-60; if(e)addR(&s,m1,1); if(q)addR(&s,m2,1);
   St s0=s; int t=0; int lo=2,hi=W-3; lo=300;hi=760;
   for(;t<Tf;t++)step(&s,lo,hi);
   if(e==0&&q==0){iss=1;int nz=0;for(int i=O-12;i<=O+n+12;i++){if((s.p[i]|s.c[i])&1)iss=0;if(s.p[i]|s.c[i])nz=1;}isf=iss&&nz;
     for(int i=lo;i<O-Tf-1;i++)if(s.c[i])cone++;}
   /* cue reaches site D=O+30 at t = D-m2 = 170 */
   int D=O+30;for(;t<D-m2;t++)step(&s,lo,hi);
   out[e][q]=s.c[D]; step(&s,lo,hi); out2[e][q]=s.c[D+1];
   if(k%97==0){rev(&s);t++;for(int u=0;u<t;u++)step(&s,lo,hi);rev(&s);if(memcmp(&s,&s0,sizeof s))revbad++;}
  }
  int w=(out[0][1]&1)&&(out[1][1]&1)&&out[0][1]!=out[1][1]&&!(out[0][0]&1)&&!(out[1][0]&1);
  int w2=(out2[0][1]&1)&&(out2[1][1]&1)&&out2[0][1]!=out2[1][1]&&!(out2[0][0]&1)&&!(out2[1][0]&1);
  settled+=iss;formed+=isf;workf+=w&&isf;work+=w;work2+=(w||w2)&&isf;
  int dd=(out[1][1]-out[1][0]-out[0][1]+out[0][0])&3;dip+=dd!=0;
 }
 printf("law %d n %d clouds %ld settled %ld formed %ld work&formed %ld work(any) %ld work at one of two places&formed %ld seconddiff!=0 %ld | controls revbad %ld cone %ld\n",LAW,n,N,settled,formed,workf,work,work2,dip,revbad,cone);
}
