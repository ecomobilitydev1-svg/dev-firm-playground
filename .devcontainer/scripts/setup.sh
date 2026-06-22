#!/bin/bash
set -e
# Non-fatal: try to set up rust and go environments
if command -v rustup >/dev/null 2>&1; then
  rustup default stable || true
fi
# Setup GOPATH for workspace
export GOPATH="/workspace/.gopath"
mkdir -p "$GOPATH"
# Install some global npm packages
if command -v npm >/dev/null 2>&1; then
  npm install -g typescript || true
  npm install -g yarn || true
  npm install -g pnpm || true
fi
# Ensure pipx and some python tools
python3 -m pip install --user pipx || true
python3 -m pipx ensurepath || true
# Print versions
echo "node: $(node --version || true)"
echo "npm: $(npm --version || true)"
echo "python: $(python3 --version || true)"
echo "go: $(go version || true)"
echo "rustc: $(rustc --version || true)"
echo "terraform: $(terraform version || true)"
echo "kubectl: $(kubectl version --client --short || true)"
echo "helm: $(helm version --short || true)"
echo "aws: $(aws --version || true)"
