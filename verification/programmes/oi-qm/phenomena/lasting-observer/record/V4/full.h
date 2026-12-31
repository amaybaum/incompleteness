// V4: every cell of Q x Q x (h+2M) simulated by the raw rule, 512 worlds. Ends: each end cell hands marks outwards (outflow), for all columns.
#include "bundle.cpp"
struct Full{int Q,h,M,Z,N;vector<char>g,live,devc;vector<V>A,B;V*o,*w;long t;int I(int x,int y,int z){return (((x+Q)%Q)*Q+(y+Q)%Q)*Z+z;}
 Full(BG&b,int M):Q(b.Q),h(b.h),M(M){Z=h+2*M;N=Q*Q*Z;g.resize(N);live.resize(N);devc.resize(N);A.resize(N);B.resize(N);o=A.data();w=B.data();for(int x=0;x<Q;x++)for(int y=0;y<Q;y++)for(int z=0;z<Z;z++){int k=z<M?0:z>=M+h?h+1:z-M+1;int i=I(x,y,z);g[i]=b.g[k][x*Q+y]-'0';live[i]=b.l[k][x*Q+y]-'0';devc[i]=z>=M&&z<M+h;}}
 static V all(int b){return _mm512_set1_epi64(b?-1:0);} static int ph(long t){return (t>>1)&1;}
 void clean(){t=1;for(int i=0;i<N;i++){o[i]=all(g[i]^ph(0));w[i]=all(g[i]^ph(1));}}
 V mw(int i){return _mm512_xor_si512(w[i],all(g[i]^ph(t)));}V mo(int i){return _mm512_xor_si512(o[i],all(g[i]^ph(t-1)));}
 void step(){static vector<V>h0,h1;h0.resize(Q*Q);h1.resize(Q*Q);for(int c=0;c<Q*Q;c++){h0[c]=mw(c*Z+1);h1[c]=mw(c*Z+Z-2);}
  for(int x=0;x<Q;x++)for(int y=0;y<Q;y++){V*a0=w+I(x+1,y,0),*a1=w+I(x-1,y,0),*a2=w+I(x,y+1,0),*a3=w+I(x,y-1,0),*m=w+I(x,y,0),*q=o+I(x,y,0);
   for(int z=1;z<Z-1;z++){V a=a0[z],b=a1[z],c=a2[z],d=a3[z],e=m[z-1],f=m[z+1];V s=_mm512_ternarylogic_epi64(a,b,c,0x96),p=_mm512_ternarylogic_epi64(a,b,c,0xE8),r=_mm512_ternarylogic_epi64(d,e,f,0x96),u=_mm512_ternarylogic_epi64(d,e,f,0xE8);
    V one=_mm512_xor_si512(s,r),k=_mm512_and_si512(s,r),two=_mm512_ternarylogic_epi64(p,u,k,0x96),four=_mm512_ternarylogic_epi64(p,u,k,0xE8);
    q[z]=_mm512_xor_si512(q[z],_mm512_or_si512(_mm512_andnot_si512(four,two),_mm512_andnot_si512(_mm512_or_si512(two,one),four)));}}
  t++;for(int c=0;c<Q*Q;c++){o[c*Z]=_mm512_xor_si512(h0[c],all(g[c*Z]^ph(t)));o[c*Z+Z-1]=_mm512_xor_si512(h1[c],all(g[c*Z+Z-1]^ph(t)));}swap(o,w);}
 void flip(V*a,int i,int k){((U*)&a[i])[k>>6]^=1ULL<<(k&63);}
 void count(vector<int>&r,int kind){r.assign(512,0);V p[16];for(auto&x:p)x=_mm512_setzero_si512();auto add=[&](V c){for(int j=0;j<16;j++){V y=_mm512_and_si512(p[j],c);p[j]=_mm512_xor_si512(p[j],c);c=y;}};
  for(int i=0;i<N;i++){bool q=kind==0?devc[i]&&live[i]:kind==1?devc[i]&&!live[i]:!devc[i];if(q){add(mw(i));add(mo(i));}}for(int j=0;j<16;j++)for(int k=0;k<512;k++)r[k]+=(((U*)&p[j])[k>>6]>>(k&63)&1)<<j;}
};
struct Hits{double p,lq,next;vector<int>c;mt19937_64 r;Hits(double p,vector<int>c,U s):p(p),c(c),r(s){lq=p>0?log1p(-p):0;next=p>0?gap():1e300;}double gap(){return floor(log(1-(r()>>11)*0x1p-53)/lq);}
 void go(Full&D){double L=512.*c.size();while(next<L){U q=(U)next;D.flip(D.w,c[q>>9],q&511);next+=1+gap();}next-=L;}};
