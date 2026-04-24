#!/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PYTHON_BIN="$SCRIPT_DIR/.venv/bin/python"

if [[ ! -x "$PYTHON_BIN" ]]; then
  echo "Virtual environment not found at $SCRIPT_DIR/.venv"
  echo "Run: make install"
  exit 1
fi

echo "Site-packages:"
"$PYTHON_BIN" -c "import site; [print(p) for p in site.getsitepackages()]"
echo "Site-packages content:"
ls -la $(python -c "import site; print(site.getsitepackages()[0])")