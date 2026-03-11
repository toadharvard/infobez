#!/bin/bash
set -e

IMAGE="aflplusplus/aflplusplus:stable"
WORKDIR="$(cd "$(dirname "$0")" && pwd)"

echo "=== 4.1.1: Фаззинг vuln.c (buffer overflow) ==="
docker run --rm -it -v "$WORKDIR:/work" "$IMAGE" bash -c '
cd /work
echo "[*] Компиляция vuln.c с ASAN..."
AFL_USE_ASAN=1 afl-clang-fast -g -O0 vuln.c -o vuln_asan
mkdir -p in_vuln out_vuln
echo "TEST" > in_vuln/seed
echo "[*] Запуск AFL (Ctrl+C для остановки)..."
afl-fuzz -i in_vuln -o out_vuln -- ./vuln_asan
'

echo ""
echo "=== 4.1.2: Фаззинг path_san.c (libcurl sanitize_cookie_path) ==="
docker run --rm -it -v "$WORKDIR:/work" "$IMAGE" bash -c '
cd /work
echo "[*] Компиляция path_san.c с ASAN..."
AFL_USE_ASAN=1 afl-clang-fast -g -O0 path_san.c -o path_san
mkdir -p in_curl out_curl
echo -n "/" > in_curl/seed1
echo -n "\"\"" > in_curl/seed2
echo -n "\"" > in_curl/seed3
echo -n "/test/" > in_curl/seed4
echo "[*] Запуск AFL (Ctrl+C для остановки)..."
afl-fuzz -i in_curl -o out_curl -- ./path_san @@
'
