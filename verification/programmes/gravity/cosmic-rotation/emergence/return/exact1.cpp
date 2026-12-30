// exact joint count of (x_{t-3},x_{t+1}) given x_{t-1}(0)=a for V={0}, d=1,2,3, brute contraction over shared sites
// output: P[a][c][y] with weights in long double
#include <cstdio>
#include <vector>
#include <cstdlib>
#include <cmath>
using namespace std; typedef double D; typedef vector<vector<D>> Mx; // [sum b][sum x']
int q,d; int R(int m){return (m+1)/3;}
int main(int c,char**v){q=atoi(v[1]);d=atoi(v[2]);
 int nd=2*d-2; int Tm=nd*(q-1); int n=2*d; int S=n*(q-1)+1;
 // g[a][T] = pmf over (b, x')   (b uniform, private uniform p at distance 2e)
 vector<D> out(q*q*q,0);
 for(int a=0;a<q;a++){
  vector<vector<D>> g(Tm+1,vector<D>(q*q,0));
  for(int T=0;T<=Tm;T++)for(int p=0;p<q;p++)for(int b=0;b<q;b++){int x=((R(a+T+p)-b)%q+q)%q; g[T][b*q+x]+=1.0/q/q;}
  vector<D> J(S*S,0);
  // convolve n gs for a given T-vector
  auto conv=[&](const vector<D>&A,int k,const vector<D>&G){ // A supports k(q-1)+1
    int s=k*(q-1)+1,s2=s+q-1; vector<D> B(s2*s2,0);
    for(int i=0;i<s;i++)for(int j=0;j<s;j++){D w=A[i*s+j]; if(w==0)continue; for(int b=0;b<q;b++)for(int x=0;x<q;x++)B[(i+b)*s2+j+x]+=w*G[b*q+x];} return B;};
  if(d==1){vector<D>A{1};A=conv(A,0,g[0]);A=conv(A,1,g[0]);J=A;}
  else if(d==2){ // cycle of four shared sites
    // pairs of opposite vertices +x,-x share with +y,-y: s1..s4
    for(int s1=0;s1<q;s1++)for(int s2=0;s2<q;s2++)for(int s3=0;s3<q;s3++)for(int s4=0;s4<q;s4++){
      vector<D>A{1};A=conv(A,0,g[s1+s2]);A=conv(A,1,g[s2+s3]);A=conv(A,2,g[s3+s4]);A=conv(A,3,g[s4+s1]);
      for(size_t i=0;i<J.size();i++)J[i]+=A[i]/pow(q,4);}
  } else { // count distribution of the six T values: combine by weight table
    // edges xs-yt, xs-zt, ys-zt. T(xs)=e(xs,y+)+e(xs,y-)+e(xs,z+)+e(xs,z-)
    // count N[Tvec] by DP over the 12 edges with map
    int B=Tm+1; long N=1; for(int i=0;i<6;i++)N*=B; vector<D> W(N,0),W2; W[0]=1; long pw[6];pw[0]=1;for(int i=1;i<6;i++)pw[i]=pw[i-1]*B;
    for(int i=0;i<6;i++)for(int j=i+1;j<6;j++){ if(i/2==j/2)continue; W2.assign(N,0); for(long k=0;k<N;k++)if(W[k])for(int s=0;s<q;s++)W2[k+s*(pw[i]+pw[j])]+=W[k]/q; W.swap(W2);}
    // contract successively: state (remaining T..., partial (i,j))
    vector<D> cur=W; long rem=N; int s=1; // layout [rem][s*s]
    for(int v=0;v<6;v++){ long r2=rem/B; int s2=s+q-1; vector<D> nx(r2*s2*s2,0);
      for(long k=0;k<rem;k++){const auto&G=g[k%B]; long k2=k/B; for(int i=0;i<s;i++)for(int j=0;j<s;j++){D w=cur[(k*s+i)*s+j]; if(w==0)continue; for(int b=0;b<q;b++)for(int x=0;x<q;x++)nx[(k2*s2+i+b)*s2+j+x]+=w*G[b*q+x];}}
      cur.swap(nx);rem=r2;s=s2;}
    J=cur;
  }
  for(int i=0;i<S;i++)for(int j=0;j<S;j++){int cc=((R(i)-a)%q+q)%q,y=((R(j)-a)%q+q)%q; out[(a*q+cc)*q+y]+=J[i*S+j];}
 }
 // out = P(c,y|a). TVs
 D mx=0,avg=0,mi=0; int ma=0,mc=0;
 for(int a=0;a<q;a++){ vector<D> py(q,0); for(int cc=0;cc<q;cc++)for(int y=0;y<q;y++)py[y]+=out[(a*q+cc)*q+y];
  for(int cc=0;cc<q;cc++){D pc=0;for(int y=0;y<q;y++)pc+=out[(a*q+cc)*q+y]; if(pc<=0)continue; D tv=0; for(int y=0;y<q;y++){D p=out[(a*q+cc)*q+y]/pc; tv+=fabs(p-py[y])/2; if(p>0)mi+=pc/q*p*log2(p/py[y]);} avg+=tv*pc/q;
   for(int c2=0;c2<cc;c2++){D p2=0,t2=0;for(int y=0;y<q;y++)p2+=out[(a*q+c2)*q+y]; if(p2<=0)continue; for(int y=0;y<q;y++)t2+=fabs(out[(a*q+cc)*q+y]/pc-out[(a*q+c2)*q+y]/p2)/2; if(t2>mx+1e-15){mx=t2;ma=a;mc=cc*100+c2;}}}}
 printf("d=%d q=%d maxTV=%.8f (a=%d, older %d vs %d) meanTV=%.8f CMI=%.8f bits\n",d,q,mx,ma,mc/100,mc%100,avg,mi);
 // P1,P2 matrices and divisor
 if(c>3){ for(int a=0;a<q;a++){for(int cc=0;cc<q;cc++){for(int y=0;y<q;y++)printf("%.17g ",out[(a*q+cc)*q+y]);}printf("\n");}}
}
