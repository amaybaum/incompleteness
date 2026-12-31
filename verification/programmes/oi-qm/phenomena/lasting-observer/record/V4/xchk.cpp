#include "bundle.cpp"
int main(int c,char**v){BG b=rd(v[1]);Dev D(b,3);D.clean();vector<int>k;for(int i=0;i<D.N;i++)if(D.dev[i]){auto[x,y,z]=D.c[i];if((x*5+y*11+z*7+x*z)%7<3)D.o[i]=_mm512_xor_si512(D.o[i],Dev::all(1));if((x*3+y*2+z*13+y*z)%9<4)D.w[i]=_mm512_xor_si512(D.w[i],Dev::all(1));}
 for(int t=2;t<=120;t++){D.step();if(t%8==0){D.count(k);printf("%d ",k[511]);}}puts("");}
