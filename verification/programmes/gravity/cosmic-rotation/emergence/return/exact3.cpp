// d=3 exact law of (S_0 mod 3q, S_2 mod 3q) given x_1(0)=a through characters. prints P(c,y|a)
#include <cstdio>
#include <vector>
#include <complex>
#include <cstdlib>
#include <cmath>
using namespace std; typedef complex<double> C; int q; int R(int m){return (m+1)/3;}
int main(int ac,char**av){q=atoi(av[1]);int A0=0,A1=q; int N=3*q,TM=4*(q-1)+1,SM=2*q-1;
 for(int a=A0;a<A1;a++){ if(2*a>q-1) break; // symmetry x->q-1-x
  vector<C> Z(N*N);
  // number of ways / kernel for x+ and x-
  for(int u=0;u<N;u++)for(int v=0;v<N;v++){
    int uu=(N-u)%N,vv=(N-v)%N; if(uu*N+vv<u*N+v){Z[u*N+v]=conj(Z[uu*N+vv]);continue;}
    vector<C> G(TM+q,0);
    for(int T=0;T<TM;T++){C s=0;for(int p=0;p<q;p++)for(int b=0;b<q;b++){int x=((R(a+T+p)-b)%q+q)%q; s+=polar(1.0,2*M_PI*((u*b+v*x)%N)/N);}G[T]=s/double(q*q);}
    // Kx(s1..s4)=sum_{e} G(sum e)G(sum(s-e)) over 0<=e_i<q,0<=s_i-e_i<q : depends on multiset; via sum s and distribution of sum e
    // K(i,j)=sum_f G(i+f)G(j+f), i,j in 0..(2q-2)+(q-1)
    int KM=3*q-2; vector<C>K(KM*KM); for(int i=0;i<KM;i++)for(int j=0;j<KM;j++){C s=0;for(int f=0;f<q;f++){s+=(i+f<TM&&j+f<TM)?G[i+f]*G[j+f]:C(0);}K[i*KM+j]=s;}
    // distribution of sum e for given s_i: box [max(0,s-q+1),min(s,q-1)] ; convolve
    auto lo=[&](int s){return s-q+1>0?s-q+1:0;};auto hi=[&](int s){return s<q-1?s:q-1;};
    C tot=0;
    for(int s1=0;s1<SM;s1++)for(int s2=s1;s2<SM;s2++){ // y+,y-
      vector<double> D12(2*q-1,0);for(int e=lo(s1);e<=hi(s1);e++)for(int f=lo(s2);f<=hi(s2);f++)D12[e+f]++;
      for(int s3=0;s3<SM;s3++)for(int s4=s3;s4<SM;s4++){
        double w=(s1==s2?1:2)*(s3==s4?1:2);
        int S=s1+s2+s3+s4; C kx=0; 
        for(int e=lo(s3);e<=hi(s3);e++)for(int f=lo(s4);f<=hi(s4);f++)for(int g=0;g<2*q-1;g++)if(D12[g]){int m=e+f+g;kx+=D12[g]*G[m]*G[S-m];}
        C m=0; for(int e=0;e<q;e++)for(int h=0;h<q;h++)m+=K[(s1+e)*KM+s4+h]*K[(s3+e)*KM+s2+h];
        tot+=w*kx*m;
      }}
    Z[u*N+v]=tot/pow(q,12);
  }
  vector<double>out(q*q,0);
  vector<C>t1(N*N,0);
  for(int s=0;s<N;s++)for(int t=0;t<N;t++){C z=0;for(int u=0;u<N;u++)for(int v=0;v<N;v++)z+=Z[u*N+v]*polar(1.0,-2*M_PI*((u*s+v*t)%N)/N);
    double p=z.real()/N/N; int c=((R(s)-a)%q+q)%q,y=((R(t)-a)%q+q)%q; out[c*q+y]+=p;}
  for(double x:out)printf("%.14g ",x);printf("\n");
 }}
