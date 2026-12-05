#include <cuda_runtime.h>
#include <iostream>
#include <vector>
#include <chrono>


constexpr int BLOCK_SIZE = 256;

int main() {
    const int N = 100000;
    const size_t bytes = N * sizeof(float);

    // 1. Allocazione e inizializzazione su Host (CPU)
    std::vector<float> h_A(N, 1.0f);
    std::vector<float> h_B(N, 2.0f);
    std::vector<float> h_C(N, 0.0f);

    
    bool corretto = true;
    for (int i = 0; i < N; ++i) {
        if (h_C[i] != 3.0f) {
            corretto = false;
            break;
        }
    }

    return 0;
}
