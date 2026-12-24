#!/bin/bash
# Собирает AdwaitaPurple: иконки Adwaita, но папки фиолетовые. Остальное наследуется от Adwaita.
# Заодно красит папки в AdwaitaCrisp (тема для Dolphin).
# Повторить после build-adwaita-crisp.sh или обновления adwaita-icon-theme.
set -euo pipefail
SRC=/usr/share/icons/Adwaita
ICONS="$HOME/.local/share/icons"
DST="$ICONS/AdwaitaPurple"
CRISP="$ICONS/AdwaitaCrisp"
recolor() { sed -E -e 's/#438de6/#7a42dc/gI' -e 's/#62a0ea/#9560f0/gI' -e 's/#a4caee/#bd9bf5/gI' \
                   -e 's/#afd4ff/#d2b8ff/gI' -e 's/#c0d5ea/#dccbf7/gI' "$1"; }
rm -rf "$DST"
for f in $(grep -lis '#62a0ea' "$SRC"/scalable/places/{folder,user}*.svg "$SRC"/scalable/status/folder*.svg "$SRC"/scalable/mimetypes/inode-directory.svg); do
  rel=${f#"$SRC"/}
  mkdir -p "$DST/$(dirname "$rel")" "$DST/16x16/$(basename "$(dirname "$rel")")"
  recolor "$f" > "$DST/$rel"
  # маленький размер рисуем из того же SVG
  rsvg-convert -w 16 -h 16 "$DST/$rel" -o "$DST/16x16/$(basename "$(dirname "$rel")")/$(basename "${rel%.svg}").png"
  if [ -d "$CRISP/$(dirname "$rel")" ]; then rm -f "$CRISP/$rel"; cp "$DST/$rel" "$CRISP/$rel"; fi
done
{
  printf '[Icon Theme]\nName=AdwaitaPurple\nComment=Adwaita с фиолетовыми папками\nInherits=Adwaita,AdwaitaLegacy,hicolor\n'
  cd "$DST"; dirs=$(find scalable 16x16 -mindepth 1 -type d | sort)
  echo "Directories=$(paste -sd, <<<"$dirs")"
  for d in $dirs; do
    c=${d#*/}; printf '\n[%s]\nContext=%s\n' "$d" "${c^}"
    case $d in 16x16/*) printf 'Size=16\nType=Fixed\n';; *) printf 'Size=128\nMinSize=24\nMaxSize=512\nType=Scalable\n';; esac
  done
} > "$DST/index.theme"
gtk-update-icon-cache -q -f "$DST" || true
[ -d "$CRISP" ] && gtk-update-icon-cache -q -f "$CRISP" || true
echo "AdwaitaPurple: $(find "$DST" -name '*.svg' | wc -l) папок"
