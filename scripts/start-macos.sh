#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT/vendor/ml-flito"

if ! command -v pixi >/dev/null 2>&1; then
  echo "Pixi is required. Install it from https://pixi.sh and run this script again."
  exit 1
fi

if [ ! -d .pixi ]; then
  bash env/setup_mac.sh
fi

exec pixi run python demos/flito/fastapi_flito_demo.py --port "${PORT:-7860}" "$@"
