#!/bin/bash
# Обновляет сводку раз в 30 секунд без мерцания
printf '\e[?25l\e[?7l'
while :; do
  out=$(fastfetch -c "$HOME/.config/hypr/deskterm/info.jsonc" --pipe false 2>/dev/null)
  printf '\e[H%s\e[J' "${out//$'\n'/$'\e[K\n'}"
  sleep 30
done
