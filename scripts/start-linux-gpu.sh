#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT/vendor/ml-flito"

if ! command -v pixi >/dev/null 2>&1; then
  echo "Pixi is required. Install it from https://pixi.sh and run this script again."
  exit 1
fi
if ! command -v nvidia-smi >/dev/null 2>&1; then
  echo "NVIDIA driver/GPU not detected. FLiTo's official Linux path requires a supported NVIDIA GPU."
  exit 1
fi

if [ ! -d .pixi ]; then
  PIXI_ENV=infer bash env/setup.sh
fi

exec pixi run -e infer python demos/flito/fastapi_flito_demo.py --port "${PORT:-7860}" "$@"
