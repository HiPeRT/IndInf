#include <stdio.h>

__global__ void prova(){
    printf("Sono dentro la GPU! Il mio id del thread: %d , block: %d,%d\n", threadIdx.x, blockIdx.x, blockIdx.y);
    return;
}


int main() {
    prova<<<dim3(2,2),2>>>();
    cudaDeviceSynchronize();
    return 0;
}
