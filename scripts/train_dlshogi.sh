#!/bin/bash
# dlshogi 学習スクリプト
# 使い方: bash train_dlshogi.sh <訓練データ.hcpe3> <テストデータ.hcpe3>

set -e
source /home/a6000_2/shogi-dl/venv/bin/activate

TRAIN_DATA=${1:?"使い方: bash train_dlshogi.sh <訓練データ> <テストデータ>"}
TEST_DATA=${2:?"テストデータを指定してください"}

echo "=== dlshogi 学習開始 ==="
echo "訓練データ: ${TRAIN_DATA}"
echo "テストデータ: ${TEST_DATA}"
echo "GPU: NVIDIA RTX A6000 (48GB)"
echo ""

python3 -m dlshogi.train \
    "${TRAIN_DATA}" \
    "${TEST_DATA}" \
    --network resnet10_swish \
    --batchsize 4096 \
    --epoch 1 \
    --lr 0.01 \
    --gpu 0 \
    --use_amp \
    --checkpoint "/home/a6000_2/shogi-dl/models/checkpoint-{epoch:03}.pth" \
    --log "/home/a6000_2/shogi-dl/logs/train.log"

echo ""
echo "=== 学習完了 ==="
