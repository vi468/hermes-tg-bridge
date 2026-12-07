#!/bin/bash
# Поднять мост mihomo под надзором launchd (macOS).
#
# Зачем: процесс, запущенный руками, умирает вместе с терминалом/сессией, и тогда
# парсер новостей остаётся без прокси. launchd поднимает его сам после падения и
# после перезагрузки.
#
# Порядок: bash macos/setup.sh && bash macos/load-service.sh
set -e

plist="$HOME/Library/LaunchAgents/com.vitcin.tg-bridge.plist"
label="com.vitcin.tg-bridge"

if [ ! -f "$plist" ]; then
  echo "нет $plist — сначала запусти macos/setup.sh"; exit 1
fi
plutil -lint "$plist"

# две копии конфликтуют за порт 1091 — ручную снимаем
pkill -f "mihomo -d $HOME/.hermes/state/tg-bridge" 2>/dev/null || true
sleep 2

launchctl bootout "gui/$(id -u)/$label" 2>/dev/null || true
launchctl bootstrap "gui/$(id -u)" "$plist"
launchctl kickstart -k "gui/$(id -u)/$label"
sleep 6

echo "--- состояние службы:"
launchctl print "gui/$(id -u)/$label" | head -4
echo "--- порт 1091:"
lsof -nP -iTCP:1091 -sTCP:LISTEN || echo "   пока никто не слушает (мост ищет узлы, до минуты)"
echo "--- проверка через мост:"
curl -s -o /dev/null -w "   api.telegram.org: HTTP %{http_code}, %{time_total}s\n" \
  --max-time 25 -x http://127.0.0.1:1091 https://api.telegram.org
curl -s -o /dev/null -w "   t.me/s/ preview:   HTTP %{http_code}, %{time_total}s\n" \
  --max-time 25 -x http://127.0.0.1:1091 https://t.me/
