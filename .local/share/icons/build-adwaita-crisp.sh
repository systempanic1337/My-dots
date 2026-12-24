#!/bin/bash
# Собирает тему иконок AdwaitaCrisp для Dolphin:
# - полноцветные SVG из Adwaita (папки, файлы, устройства) — чёткие при любом размере;
# - без AdwaitaLegacy (её мелкие PNG растягивались и были мутными);
# - монохромные (symbolic) значки перекрашены в белый для тёмной темы,
#   и доступны также под обычными именами (go-previous, user-home и т.п.),
#   если для них нет полноцветной версии.
# Повторный запуск пересобирает тему (например, после обновления adwaita-icon-theme).
set -euo pipefail

SRC=/usr/share/icons/Adwaita
DST="$HOME/.local/share/icons/AdwaitaCrisp"
rm -rf "$DST"
mkdir -p "$DST"

dirs=()

# 1. Полноцветные scalable-иконки — ссылками на оригинал
for d in "$SRC"/scalable/*/; do
  ctx=$(basename "$d")
  mkdir -p "$DST/scalable/$ctx"
  for f in "$d"*.svg; do ln -s "$f" "$DST/scalable/$ctx/"; done
  dirs+=("scalable/$ctx")
done

# 2. Symbolic-иконки — белые копии (+ обычное имя, если полноцветной нет)
for d in "$SRC"/symbolic/*/; do
  ctx=$(basename "$d")
  out="$DST/symbolic/$ctx"
  mkdir -p "$out"
  for f in "$d"*.svg; do
    name=$(basename "$f")
    sed -E -e 's/fill="#(2e3436|222222|241f31|000000|2e3434|474747)"/fill="#ffffff"/gI' \
           -e 's/fill:#(2e3436|222222|241f31|000000|2e3434|474747)/fill:#ffffff/gI' "$f" > "$out/$name"
    [[ "$name" == *-symbolic.svg ]] || continue
    plain="${name%-symbolic.svg}.svg"
    if ! ls "$SRC"/scalable/*/"$plain" >/dev/null 2>&1; then
      ln -sf "$name" "$out/$plain"
    fi
  done
  dirs+=("symbolic/$ctx")
done

# 3. Значки для левой панели Dolphin (как в Files)
mkdir -p "$DST/sidebar"
declare -A SIDEBAR=(
  [sidebar-home]=places/user-home-symbolic.svg
  [sidebar-recent]=actions/document-open-recent-symbolic.svg
  [sidebar-starred]=status/starred-symbolic.svg
  [sidebar-network]=places/network-workgroup-symbolic.svg
  [sidebar-trash]=places/user-trash-symbolic.svg
)
for n in "${!SIDEBAR[@]}"; do cp "$DST/symbolic/${SIDEBAR[$n]}" "$DST/sidebar/$n.svg"; done
dirs+=("sidebar")

# Dolphin сам подменяет значок корзины на user-trash-full, когда в ней есть файлы —
# делаем его тоже белым монохромным, как в Files
rm -f "$DST/scalable/places/user-trash-full.svg" "$DST/scalable/places/user-trash.svg"
cp "$DST/symbolic/places/user-trash-full-symbolic.svg" "$DST/scalable/places/user-trash-full.svg" 2>/dev/null \
  || cp "$DST/symbolic/places/user-trash-symbolic.svg" "$DST/scalable/places/user-trash-full.svg"
cp "$DST/symbolic/places/user-trash-symbolic.svg" "$DST/scalable/places/user-trash.svg"

# 4. index.theme
{
  echo "[Icon Theme]"
  echo "Name=AdwaitaCrisp"
  echo "Comment=Adwaita без мутных PNG, белые symbolic-значки (для Dolphin)"
  echo "Inherits=hicolor"
  echo "Directories=$(IFS=,; echo "${dirs[*]}")"
  echo
  for d in "${dirs[@]}"; do
    ctx=${d#*/}
    echo "[$d]"
    case "$d" in
      scalable/*) echo "Context=${ctx^}"; echo "Size=128"; echo "MinSize=8"; echo "MaxSize=512" ;;
      *)          echo "Context=${ctx^}"; echo "Size=16";  echo "MinSize=8"; echo "MaxSize=512" ;;
    esac
    echo "Type=Scalable"
    echo
  done
} > "$DST/index.theme"

gtk-update-icon-cache -q -f "$DST" 2>/dev/null || true
echo "AdwaitaCrisp: ${#dirs[@]} папок, $(find "$DST" -name '*.svg' | wc -l) иконок"
