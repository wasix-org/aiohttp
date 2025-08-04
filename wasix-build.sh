#! /bin/bash

set -exuo pipefail

rm -rf build dist *.egg-info

source .cross-venv/bin/activate

export WASIXCC_WASM_EXCEPTIONS=yes
export WASIXCC_PIC=yes
make cythonize
make generate-llhttp
python -m build --wheel . --config-setting use-system-libuv