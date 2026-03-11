# Лабораторная 4.1 — AFL-фаззер

Фаззинг проводится в Docker-контейнере `aflplusplus/aflplusplus:stable` с использованием `afl-clang-fast` и AddressSanitizer (ASAN).

---

## 4.1.1 Переполнение буфера в своем коде
Фаззинг программы `vuln.c`, которая читает 1024 байта в буфер размером 32 байта (Stack Buffer Overflow).

**Запуск:**
```bash
AFL_USE_ASAN=1 afl-clang-fast -g -O0 vuln.c -o vuln_asan
afl-fuzz -i in_vuln -o out_vuln -- ./vuln_asan
```

**Пруфы:**
- [Статистика AFL](./proof/4.1.1-fuzzer-stats.txt)
- [Hex-дамп краша (57 байт)](./proof/4.1.1-crash-input-hex.txt)
- [ASAN-отчёт (stack-buffer-overflow)](./proof/4.1.1-asan-report.txt)

---

## 4.1.2 Уязвимость в libcurl 7.34.0
Фаззинг функции `sanitize_cookie_path()`, содержащей Heap Buffer Overflow (CVE-2014-3620). Уязвимость триггерится при передаче одиночной кавычки `"` из-за ошибки в логике `strlen() - 1`.

**Запуск:**
```bash
AFL_USE_ASAN=1 afl-clang-fast -g -O0 path_san.c -o path_san
afl-fuzz -i in_curl -o out_curl -- ./path_san @@
```

**Пруфы:**
- [Статистика AFL](./proof/4.1.2-fuzzer-stats.txt)
- [Hex-дамп краша (символ `\"`)](./proof/4.1.2-crash-inputs-hex.txt)
- [ASAN-отчёт (heap-buffer-overflow)](./proof/4.1.2-asan-report.txt)