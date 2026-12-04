#!/bin/bash
# Build rl_sar on Jetson Orin for Go2 hardware deployment
# Workaround: IS_JETSON is never set by rl_sar's own scripts (bug)

set -e

echo "=== Go2 Jetson Build ==="
echo "Setting IS_JETSON=true (required workaround)"
export IS_JETSON=true

echo "Building in hardware mode (-m)..."
cd ~/rl_sar
./build.sh -m

echo ""
echo "=== Build complete ==="
echo "Binary: ~/rl_sar/cmake_build/bin/rl_real_go2"
echo "Run:    ./cmake_build/bin/rl_real_go2 eth0"
echo "Keys:   0 = stand, 1 = locomotion, then use remote controller"
echo "E-stop: L2 (hold) + B (tap) on remote"
