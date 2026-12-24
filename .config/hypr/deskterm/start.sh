#!/bin/bash
# Мини-терминалы kitty, закреплённые на рабочем столе основного монитора (Acer).
#   start.sh        запустить / перезапустить      start.sh stop   убрать
D="$HOME/.config/hypr/deskterm"
RUN="${XDG_RUNTIME_DIR:-/tmp}/deskterm.pids"
if [ -f "$RUN" ]; then
  while read -r p; do
    grep -qz deskterm "/proc/$p/cmdline" 2>/dev/null && kill "$p"
  done < "$RUN"
  rm -f "$RUN"; sleep 0.5
fi
[ "$1" = stop ] && exit 0

for _ in $(seq 20); do
  OUT=$(hyprctl monitors -j | jq -r '[.[]|select(.description|test("VG272U"))][0].name // empty')
  [ -n "$OUT" ] && break; sleep 0.5
done
[ -n "$OUT" ] || OUT=$(hyprctl monitors -j | jq -r '.[0].name')
export DESKTERM_OUT="$OUT"

setsid quickshell -p "$D/frames.qml" >/dev/null 2>&1 &
echo $! >> "$RUN"
for _ in $(seq 40); do hyprctl layers | grep -q deskterm-frame && break; sleep 0.1; done
sleep 0.3

term() { # имя x y ширина высота шрифт команда...
  local n=$1 x=$2 y=$3 w=$4 h=$5 f=$6; shift 6
  setsid kitten panel --edge=none --layer=bottom --output-name="$OUT" --app-id="deskterm-$n" \
    --margin-left="$x" --margin-top="$y" --columns="${w}px" --lines="${h}px" \
    -o background_opacity=0 -o window_padding_width=0 -o font_size="$f" -o cursor_trail=0 \
    "$@" >/dev/null 2>&1 &
  echo $! >> "$RUN"
}
term info 82 24 532 260 11 bash "$D/info.sh"
term cava 1844 1064 684 348 11 cava -p "$D/cava.conf"
