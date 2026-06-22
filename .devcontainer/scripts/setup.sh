#!/bin/bash
set -e
# example helper: install commitizen via pipx if python available
python3 -m pip install --user pipx || true
python3 -m pipx ensurepath || true
# ensure node is available
if command -v node >/dev/null 2>&1; then
  echo "node present: $(node --version)"
else
  echo "node not present; devcontainer feature should install it"
fi
