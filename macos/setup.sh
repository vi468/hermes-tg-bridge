#!/bin/bash
# Готовит постоянный мост mihomo на маке: бинарник, рабочий каталог, плист.
# Сам не запускает через launchd (изнутри Hermes это запрещено) — запускает владелец.
set -e

BIN_DIR="$HOME/.hermes/bin"
STATE="$HOME/.hermes/state/tg-bridge"
SB_SRC="$HOME/.hermes/cache/scratch/tgbridge/bin/mihomo"
KIT="$HOME/dev/hermes-tg-bridge"

mkdir -p "$BIN_DIR" "$STATE"

if [ ! -x "$BIN_DIR/mihomo" ]; then
  if [ -x "$SB_SRC" ]; then
    cp "$SB_SRC" "$BIN_DIR/mihomo"
    echo "бинарник скопирован из scratch (больше не пропадёт при чистке)"
  else
    echo "нет исходного бинарника, качаю заново"
    url="https://github.com/MetaCubeX/mihomo/releases/download/v1.19.34/mihomo-darwin-arm64-v1.19.34.gz"
    curl -sL --max-time 300 -o /tmp/mihomo.gz "$url"
    gunzip -c /tmp/mihomo.gz > "$BIN_DIR/mihomo"
    rm -f /tmp/mihomo.gz
  fi
fi
chmod +x "$BIN_DIR/mihomo"
"$BIN_DIR/mihomo" -v | head -1

cp "$KIT/config.yaml" "$STATE/config.yaml"
echo "конфиг: $STATE/config.yaml"

cat > "$HOME/Library/LaunchAgents/com.vitcin.tg-bridge.plist" <<PLIST
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>Label</key><string>com.vitcin.tg-bridge</string>
    <key>ProgramArguments</key>
    <array>
        <string>$BIN_DIR/mihomo</string>
        <string>-d</string>
        <string>$STATE</string>
    </array>
    <key>RunAtLoad</key><true/>
    <key>KeepAlive</key><true/>
    <key>ThrottleInterval</key><integer>10</integer>
    <key>StandardOutPath</key><string>$HOME/.hermes/logs/tg-bridge.log</string>
    <key>StandardErrorPath</key><string>$HOME/.hermes/logs/tg-bridge.err.log</string>
</dict>
</plist>
PLIST
plutil -lint "$HOME/Library/LaunchAgents/com.vitcin.tg-bridge.plist"
echo "плист готов"
