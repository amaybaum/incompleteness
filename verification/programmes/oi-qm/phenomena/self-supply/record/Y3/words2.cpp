// T-source gate: exact reduced lanes (window = full light cone); all pairs of words of n bits; order and delay law, isolation, resets
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <cstdint>
#include <vector>
int main(int c,char**v){int n=atoi(v[1]),Q=atoi(v[2]);const int ta0=0;long bad=0,iso=0,tot=0;
 int T=n*Q+2*n+20, R=T+n*Q+20; // slices relative: start slice s0=-10
 std::vector<uint8_t> a(2*R+1),a2,b,b2;
 for(int A=0;A<1<<n;A++)for(int B=0;B<1<<n;B++){tot++;
  std::vector<uint8_t> ao(2*R+3,0),an(2*R+3,0),bo(2*R+3,0),bn(2*R+3,0);int O=R+1;int s=-10; // an= slice s, ao = slice s-1; arrival of bit j at slice jQ+?, odd parity: arrival slice even
  for(int j=0;j<n;j++){if(A>>j&1){int z=-(j*Q-s);an[O+z]=1;ao[O+z-1]=1;}if(B>>j&1){int z=(j*Q-s);bn[O+z]=1;bo[O+z+1]=1;}}
  bool fo=0,fn=0;int j=0,N=0;bool ok=true;
  while(s<T){ // step
   bool nf=fo^((s&1)==0&&an[O]&&bn[O]);
   if((s&1)==0&&an[O]&&bn[O]&&!fo){for(int z=-6;z<=6;z++)if(an[O+z]!=(z==0)||bn[O+z]!=(z==0)||ao[O+z]!=(z==-1)||bo[O+z]!=(z==1)){iso++;ok=false;}}
   if(fn&&(!(an[O+1]|bn[O+1])||!(an[O-1]|bn[O-1])))ok=false;
   std::vector<uint8_t> x(ao),y(bo);for(int z=1;z<2*R+2;z++){int f=(z==O&&fn);x[z]^=(an[z-1]+an[z+1])>f;y[z]^=(bn[z-1]+bn[z+1])>f;}
   ao.swap(an);an.swap(x);bo.swap(bn);bn.swap(y);fo=fn;fn=nf;s++;
   // use j: contact at slice jQ+2N+1
   while(j<n&&s==j*Q+2*N+1){bool w=(A>>j&1)&&(B>>j&1);if(fn!=w)ok=false;if(w){N++;}j++;goto done;} if(fn)ok=false; done:;
  }
  if(j<n)ok=false; if(!ok)bad++; }
 printf("n %d Q %d words %ld wrong %ld (non-isolated meetings %ld)\n",n,Q,tot,bad,iso);}
