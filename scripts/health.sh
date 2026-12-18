#!/usr/bin/env bash

LIMIT=${1:-80}
DISK_PCT=$(df --output=pcent / | tail -n 1 | tr -dc '0-9')
UFW_STATE=$(sudo ufw status | head -n 1)

echo "========================================"
echo "  Сводка по серверу: $(hostname)"
echo "  Время: $(date '+%Y-%m-%d %H:%M:%S')"
echo "  Аптайм: $(uptime -p)"
echo "========================================"

echo ""
echo "[Быстрая проверка] (порог диска: ${LIMIT}%)"
if [ "$DISK_PCT" -ge "$LIMIT" ]; then
    echo "  [ВНИМАНИЕ] Диск / занят на ${DISK_PCT}% (порог ${LIMIT}%)!"
else
    echo "  [OK] Диск / занят на ${DISK_PCT}% (норма)"
fi

if [ "$UFW_STATE" = "Status: active" ]; then
    echo "  [OK] Фаервол UFW активен"
else
    echo "  [ВНИМАНИЕ] Фаервол UFW не активен ($UFW_STATE)!"
fi

echo ""
echo "[Память]"
free -h

echo ""
echo "[Открытые TCP-порты (LISTEN)]"
sudo ss -tlpn
