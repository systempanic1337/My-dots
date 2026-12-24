hl.on("hyprland.start", function()
  hl.exec_cmd("wl-paste --type text --watch cliphist store")
  hl.exec_cmd("wl-paste --type image --watch cliphist store")
  hl.exec_cmd("systemctl --user enable --now easyeffects")
  hl.exec_cmd("serpantinumd start")
  hl.exec_cmd(os.getenv("HOME") .. "/.config/hypr/scripts/gsr-start.sh") -- запись экрана (Alt+Z), всегда основной монитор Acer 240 Гц
  hl.exec_cmd(os.getenv("HOME") .. "/.config/hypr/deskterm/start.sh") -- мини-терминалы на рабочем столе
end)
