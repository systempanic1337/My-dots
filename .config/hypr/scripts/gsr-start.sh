#!/bin/bash
# Запуск GPU Screen Recorder (Alt+Z) с записью основного монитора — Acer 240 Гц.
# Имена портов (DP-1/DP-4 и т.п.) меняются между перезагрузками, поэтому монитор
# ищется по модели и его текущее имя подставляется в настройки записи и Instant Replay.
MONITOR_DESC="Acer Technologies VG272U W2"
CONFIG="$HOME/.config/gpu-screen-recorder/config_ui"

# дождаться, пока Hyprland отдаст список мониторов
for _ in $(seq 1 20); do
  NAME=$(hyprctl monitors -j 2>/dev/null | python3 -I -c '
import json, sys
desc = sys.argv[1]
for m in json.load(sys.stdin):
    if m["description"].startswith(desc):
        print(m["name"]); break
' "$MONITOR_DESC")
  [ -n "$NAME" ] && break
  sleep 0.5
done

if [ -n "$NAME" ] && [ -f "$CONFIG" ]; then
  python3 -I - "$CONFIG" "$NAME" <<'EOF'
import json, sys
path, name = sys.argv[1], sys.argv[2]
d = json.load(open(path))
for section in ("replay", "record"):
    d[section]["record_options"]["record_area_option"] = name
json.dump(d, open(path, "w"), indent=2)
EOF
fi

exec gsr-ui launch-daemon
