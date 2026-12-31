#include "bundle.cpp"
// lifetime of a WRITTEN bit 1: clean device, one fixed train of movers on the 8 lanes writes it (the train is drawn once, the same for all 512 worlds), then errors.
// file d T seed S rate
int main(int c,char**v){BG b=rd(v[1]);double d=atof(v[2]);long T=atol(v[3]);mt19937_64 r(atoll(v[4]));int S=atoi(v[5]);double rate=atof(v[6]);vector<int>k;
 // choose the train: 512 candidates without errors, the one with most wrong slots after 10 H ticks
 Dev D(b,3);D.clean();vector<vector<V>>tr(S,vector<V>(D.end.size()));for(auto&x:tr)for(auto&a:x)for(int q=0;q<8;q++){U m=0;for(int j=0;j<64;j++)if((r()>>11)*0x1p-53<rate)m|=1ULL<<j;((U*)&a)[q]=m;}
 for(int t=0;t<S;t++){D.step();for(size_t e=0;e<D.end.size();e++)D.w[D.end[e].first]=_mm512_xor_si512(D.w[D.end[e].first],tr[t][e]);}for(int t=0;t<10*D.h;t++)D.step();D.count(k);int best=max_element(k.begin(),k.end())-k.begin();
 printf("%s train of %d ticks: best candidate leaves %.3f wrong, median %.3f; ",v[1]+6,S,k[best]/2./D.n,[&]{auto q=k;sort(q.begin(),q.end());return q[256]/2./D.n;}());
 Dev E(b,3);E.clean();Noise q(d/2,r());double p=1,lt=0,cr=-1;for(long t=1;t<=T;t++){E.step();q.hit(E);if(t<=S)for(size_t e=0;e<E.end.size();e++){U m=((U*)&tr[t-1][e])[best>>6]>>(best&63)&1;if(m)E.w[E.end[e].first]=_mm512_xor_si512(E.w[E.end[e].first],Dev::all(1));}
  if(c>7&&(t==S+4*E.h||(t%(T/40)==0&&t>S+4*E.h))){E.count(k);double f=0,m=0;for(int x:k){f+=x>=0.1*2*E.n;m+=x;}printf("[%.3f: %.2f %.2f]",t*d,f/512,m/512/2/E.n);}if(t%(T/400)==0&&t>S+4*E.h){E.count(k);double f=0;for(int x:k)f+=x>=0.1*2*E.n;f/=512;if(f<2/3.){if(cr<0)cr=lt+(t-lt)*(p-2/3.)/(p-f);if(c<=7||f<0.2)break;}p=f;lt=t;}}
 printf("d=%g written bit 1 lives T*d = %.2f (bound %.2f)\n",d,cr*d,log(24.5*E.n));}
