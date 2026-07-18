#!/bin/sh
cd "$(dirname "$0")"

# krig-miner auto-detects the GPU backend: CUDA first, then ROCm (HIP runtime
# 6 tried before 7). Optional flags to add below:
#   --rocm-runtime 6|7   pin the HIP runtime major
#   --no-cuda            disable the CUDA backend (AMD-only rig)
#   --no-rocm            disable the ROCm backend (NVIDIA-only rig)

exec ./krig-miner --url stratum+ssl://prl.kryptex.network:8048 --user WALLET/WORKER
