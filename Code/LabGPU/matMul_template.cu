#include <chrono>
#include <cmath>
#include <cstdio>
#include <cstdlib>
#include <cuda_runtime.h>
#include <iomanip>
#include <iostream>
#include <vector>


bool verificaRisultato(const std::vector<float>& C, int N, float valoreAtteso) {
    for (int i = 0; i < N * N; ++i) {
        if (std::fabs(C[i] - valoreAtteso) > 1e-3f) {
            return false;
        }
    }
    return true;
}

int main() {

    const int N = 1024;
    const size_t bytes = static_cast<size_t>(N) * N * sizeof(float);

    std::vector<float> h_A(N * N, 1.0f);
    std::vector<float> h_B(N * N, 2.0f);
    std::vector<float> h_C_naive(N * N, 0.0f);
    std::vector<float> h_C_tiled(N * N, 0.0f);
    const float valoreAtteso = 2.0f * N;

    float *d_A = nullptr, *d_B = nullptr, *d_C = nullptr;
    CUDA_CHECK(cudaMalloc(&d_A, bytes));
    CUDA_CHECK(cudaMalloc(&d_B, bytes));
    CUDA_CHECK(cudaMalloc(&d_C, bytes));

    CUDA_CHECK(cudaMemcpy(d_A, h_A.data(), bytes, cudaMemcpyHostToDevice));
    CUDA_CHECK(cudaMemcpy(d_B, h_B.data(), bytes, cudaMemcpyHostToDevice));



    CUDA_CHECK(cudaMemcpy(h_C_naive.data(), d_C, bytes, cudaMemcpyDeviceToHost));

    verificaRisultato(h_C_naive, N, valoreAtteso)



    CUDA_CHECK(cudaFree(d_A));
    CUDA_CHECK(cudaFree(d_B));
    CUDA_CHECK(cudaFree(d_C));

    return 0;
}
