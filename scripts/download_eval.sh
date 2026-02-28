#!/bin/bash
# やねうら王の評価関数ファイルをダウンロードするスクリプト
# NNUE評価関数ファイル (nn.bin) が必要です

set -e
EVAL_DIR="/home/a6000_2/shogi-dl/eval"

echo "=== やねうら王 評価関数ダウンロード ==="
echo ""
echo "NNUE評価関数ファイルは以下からダウンロードしてください:"
echo "  GitHub Releases: https://github.com/yaneurao/YaneuraOu/releases"
echo ""
echo "ダウンロード後、以下のディレクトリに配置してください:"
echo "  ${EVAL_DIR}/nn.bin"
echo ""
echo "または、Stockfish互換のNNUEファイルも使用可能です。"
echo ""

# dlshogi用のモデルファイル
echo "=== dlshogi モデルファイル ==="
echo ""
echo "dlshogiのモデルファイルは以下からダウンロードしてください:"
echo "  GitHub Releases: https://github.com/TadaoYamaoka/DeepLearningShogi/releases"
echo ""
echo "ダウンロード後、以下のディレクトリに配置してください:"
echo "  /home/a6000_2/shogi-dl/models/"
