#!/bin/bash
# ふかうら王 (DL版やねうら王) ビルドスクリプト
# 事前にCUDA Toolkit + TensorRTのインストールが必要
# 使い方: bash build_yaneuraou_deep.sh

set -e

YANEURAOU_DIR="/home/a6000_2/shogi-dl/YaneuraOu/source"

echo "=== ふかうら王ビルド (TensorRT版) ==="

# CUDA Toolkit が利用可能か確認
if ! command -v nvcc &> /dev/null; then
    echo "エラー: CUDA Toolkit がインストールされていません"
    echo "先に scripts/setup_cuda_toolkit.sh を実行してください"
    exit 1
fi

cd "${YANEURAOU_DIR}"

make clean 2>/dev/null || true

make \
    COMPILER=g++ \
    TARGET_CPU=AVX2 \
    YANEURAOU_EDITION=YANEURAOU_ENGINE_DEEP_TENSOR_RT_UBUNTU \
    normal \
    -j$(nproc)

echo ""
echo "=== ビルド完了 ==="
echo "実行ファイル: ${YANEURAOU_DIR}/YaneuraOu-by-gcc"
