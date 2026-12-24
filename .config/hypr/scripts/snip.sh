#!/bin/bash
# Скриншоты как в Windows (Ножницы / Snipping Tool).
#
#   snip.sh          — Win+Shift+S: экран замирает и затемняется, выделите область мышкой
#                      или просто кликните по окну, чтобы снять его целиком. Esc — отмена.
#   snip.sh --full   — Win+Alt+S: весь экран сразу.
#
# Снимок копируется в буфер (Ctrl+V), сохраняется в ~/Pictures/Screenshots,
# а в уведомлении есть кнопка «Изменить» — открывает редактор satty для пометок.
#
# «Пауза»: сначала делается кадр всего экрана, и выделенная область вырезается из него —
# на снимке будет то, что было в момент нажатия. Если установлен hyprpicker,
# картинка на экране ещё и визуально замирает, пока вы выделяете.

dir="$HOME/Pictures/Screenshots"
mkdir -p "$dir"
file="$dir/Screenshot_$(date +%Y-%m-%d_%H-%M-%S).png"
tmp="$(mktemp --suffix=.png)"
trap 'rm -f "$tmp"; [ -n "$freeze_pid" ] && kill "$freeze_pid" 2>/dev/null' EXIT

# не запускать второй раз, пока идёт выделение
exec 9>"${XDG_RUNTIME_DIR:-/tmp}/snip.lock"
flock -n 9 || exit 0

if [ "$1" = "--full" ]; then
  grim "$file" || exit 1
else
  # 1. кадр всего экрана в момент нажатия
  grim "$tmp" || exit 1

  # 2. визуальная пауза (если есть hyprpicker): -r показывает замороженный кадр, -z без лупы
  if command -v hyprpicker >/dev/null; then
    hyprpicker -r -z >/dev/null 2>&1 &
    freeze_pid=$!
    sleep 0.1
  fi

  # 3. окна на видимых рабочих столах — по ним можно просто кликнуть
  windows=$(hyprctl -j monitors 2>/dev/null | jq -r '[.[].activeWorkspace.id] | @json' |
    xargs -I{} sh -c "hyprctl -j clients | jq -r --argjson ws '{}' '.[] | select(.mapped and (.hidden | not) and ([.workspace.id] | inside(\$ws))) | \"\(.at[0]),\(.at[1]) \(.size[0])x\(.size[1])\"'")

  # 4. выделение: затемнение вокруг, белая рамка (как в Windows)
  region=$(printf '%s\n' "$windows" | slurp -b 00000088 -s 00000000 -c ffffffff -w 2 -B 00000000)
  status=$?
  [ -n "$freeze_pid" ] && kill "$freeze_pid" 2>/dev/null && freeze_pid=""
  [ $status -ne 0 ] || [ -z "$region" ] && exit 0      # Esc — отмена

  # 5. вырезать область из кадра, сделанного в момент нажатия
  read -r xy wh <<<"$region"
  x=${xy%,*}; y=${xy#*,}; w=${wh%x*}; h=${wh#*x}
  # координаты на экране могут начинаться не с 0 (несколько мониторов)
  read -r ox oy < <(hyprctl -j monitors | jq -r '[([.[].x] | min), ([.[].y] | min)] | "\(.[0]) \(.[1])"')
  magick "$tmp" -crop "${w}x${h}+$((x - ox))+$((y - oy))" +repage "$file" || exit 1
fi

wl-copy --type image/png < "$file"

# снимок готов — снять «замок», чтобы следующий Win+Shift+S сработал сразу
flock -u 9; exec 9>&-

# уведомление с кнопкой «Изменить» — ждёт в фоне, скрипт не блокирует
(
  action=$(notify-send -a "Скриншот" -i "$file" -A edit="Изменить" \
           "Скриншот скопирован" "Сохранён в Pictures/Screenshots")
  if [ "$action" = "edit" ]; then
    satty --filename "$file" --output-filename "$file" \
          --copy-command wl-copy --early-exit --initial-tool brush
  fi
) >/dev/null 2>&1 &
disown
