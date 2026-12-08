#!/bin/sh
# Rebuild docs.db (library 2026.11.01, incl. VAST) from its parts:  sh join.sh   -> ./docs.db next to search.py
set -e
cd "$(dirname "$0")"
check() { if command -v sha256sum >/dev/null 2>&1 && sha256sum --version >/dev/null 2>&1; then sha256sum -c "$1"; else shasum -a 256 -c "$1"; fi; }
grep 'part-' SHA256SUMS > .sums-parts; grep '  docs.db$' SHA256SUMS > .sums-db
check .sums-parts
cat docs.db.gz.part-* | gunzip > docs.db
check .sums-db
rm -f .sums-parts .sums-db
echo "ok: python3 search.py search \"vip pool\""
