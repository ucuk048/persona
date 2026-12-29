#!/usr/bin/env bash
set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
OUT_DIR="$(dirname "$SCRIPT_DIR")"

for name in antigravity-laptop-bundle.zip antigravity-hp-bundle.zip antigravity-hermes-bundle.zip; do
  if ls "$SCRIPT_DIR/${name}.part"* >/dev/null 2>&1; then
    echo "Menggabungkan part -> $name ..."
    cat "$SCRIPT_DIR/${name}.part"* > "$OUT_DIR/$name"
    expected="$(grep "  ${name}\$" "$SCRIPT_DIR/SHA256SUMS.txt" | awk '{print $1}')"
    if command -v sha256sum >/dev/null 2>&1; then
      actual="$(sha256sum "$OUT_DIR/$name" | awk '{print $1}')"
    else
      actual="$(shasum -a 256 "$OUT_DIR/$name" | awk '{print $1}')"
    fi
    if [ "$actual" != "$expected" ]; then
      echo "ERROR: SHA-256 tidak cocok untuk $name ($actual vs $expected)" >&2
      exit 1
    fi
    echo "  [OK] $name | SHA-256 valid"
  fi
done
