#include <stdio.h>
#include <unistd.h>
#include <sys/syscall.h>
__attribute__((aligned(65536))) char __heap_base[64<<20];
int shim_mem_size(int m){ return 0xFFFF; }
int shim_mem_grow(int m,int d){ return -1; }
int blood_main(int,char**,char**);
int main(int c,char**v,char**e){ char b[128]; int r=blood_main(c,v,e);
 int n=snprintf(b,sizeof b,"pointer bytes: %d, blood main returned %d (15 = all pass)\n",(int)sizeof(void*),r);
 syscall(SYS_write,1,b,n); return r; }
