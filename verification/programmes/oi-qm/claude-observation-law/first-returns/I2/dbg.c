#include "l4.h"
int main(){for(int k=1;k<16;k++){int O=500;St s;memset(&s,0,sizeof s);int m=O-10;for(int j=0;j<4;j++)if(k>>j&1){if(j&1)s.p[O+j]=2;else s.c[O+j]=2;}addR(&s,m,1);
 for(int r=0;r<2;r++){for(int i=O-12;i<=O+26;i++){int v=((i-O)&1)?s.p[i]:s.c[i];putchar(v?'0'+v:'.');}printf("   ");for(int t=0;t<30;t++)step(&s,2,W-3);}puts("");}}
