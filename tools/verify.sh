#!/usr/bin/env bash
# 校验 dist/ 下的 APK 与 SHA256SUMS 是否一致
set -euo pipefail
cd "$(dirname "$0")/../dist"
if command -v sha256sum >/dev/null 2>&1; then
  sha256sum -c SHA256SUMS
else
  shasum -a 256 -c SHA256SUMS
fi
