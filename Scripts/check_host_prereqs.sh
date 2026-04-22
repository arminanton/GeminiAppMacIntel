#!/usr/bin/env bash
set -euo pipefail

echo "== Host prerequisite check =="
echo "Date: $(date)"
echo "Machine architecture: $(uname -m)"
echo "macOS version: $(sw_vers -productVersion 2>/dev/null || echo 'unknown')"
echo

fail=0

check_command() {
  local command_name="$1"
  local human_name="$2"
  if command -v "$command_name" >/dev/null 2>&1; then
    echo "[OK] $human_name -> $(command -v "$command_name")"
  else
    echo "[MISSING] $human_name ($command_name)"
    fail=1
  fi
}

if [[ "$(uname -m)" != "x86_64" ]]; then
  echo "[WARN] This guide is written for an Intel Mac. You are on $(uname -m)."
else
  echo "[OK] Intel architecture detected."
fi

check_command xcodebuild "Xcode build tools"
check_command swift "Swift toolchain"
check_command xcodegen "XcodeGen"
check_command python3 "Python 3"

if command -v xcode-select >/dev/null 2>&1; then
  echo "[INFO] xcode-select path: $(xcode-select -p 2>/dev/null || echo 'not configured')"
fi

if command -v xcodebuild >/dev/null 2>&1; then
  echo "[INFO] xcodebuild version:"
  xcodebuild -version || true
fi

if command -v swift >/dev/null 2>&1; then
  echo "[INFO] swift version:"
  swift --version || true
fi

if command -v xcodegen >/dev/null 2>&1; then
  echo "[INFO] xcodegen version:"
  xcodegen --version || true
fi

echo
if [[ "$fail" -ne 0 ]]; then
  echo "One or more required tools are missing."
  exit 1
fi

echo "All required command-line tools appear to be installed."
