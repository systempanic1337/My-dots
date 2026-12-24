hl.config({
  general = {
    border_size = 2,
    gaps_in = 6,
    gaps_out = 12,
    float_gaps = 12,
    col = {
      active_border = { colors = { "rgba(a66bffee)", "rgba(d29bffee)", "rgba(6a3dc8ee)" }, angle = 45 },
      inactive_border = "rgba(37255380)",
    },
    resize_on_border = true,
    extend_border_grab_area = 30,
  },

  decoration = {
    rounding = 14,
    active_opacity = 1.0,
    inactive_opacity = 1.0,
    fullscreen_opacity = 1.0,
    blur = {
      enabled = true,
      size = 4,
      passes = 2,
      new_optimizations = true,
      vibrancy = 0.5,
      vibrancy_darkness = 0.2,
      brightness = 1.15,
      noise = 0.015,
      popups = true,
    },
    shadow = {
      enabled = true,
      range = 22,
      render_power = 3,
      color = "rgba(0b041ccc)",
      color_inactive = "rgba(05020c99)",
    },
  },

  input = {
    kb_layout = "us,ru",
    kb_options = "",
    accel_profile = "flat",
    touchpad = {
      natural_scroll = true,
      disable_while_typing = false,
    },
  },

  misc = {
    focus_on_activate = false,
    font_family = "Inter",
    disable_hyprland_logo = true,
    disable_splash_rendering = true,
  },
})

hl.curve("myBezier", { type = "bezier", points = { {0.05, 0.9}, {0.1, 1.05} } })

hl.animation({ leaf = "windows", enabled = true, speed = 5, bezier = "myBezier", style = "popin 80%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 5, bezier = "myBezier", style = "popin 80%" })
hl.animation({ leaf = "layers", enabled = true, speed = 5, bezier = "myBezier", style = "fade" })
hl.animation({ leaf = "layersIn", enabled = true, speed = 5, bezier = "myBezier", style = "fade" })
hl.animation({ leaf = "layersOut", enabled = true, speed = 5, bezier = "myBezier", style = "fade" })
hl.animation({ leaf = "fade", enabled = true, speed = 5, bezier = "myBezier" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 5, bezier = "myBezier", style = "slide" })
hl.animation({ leaf = "specialWorkspaceIn", enabled = true, speed = 5, bezier = "myBezier", style = "fade" })
hl.animation({ leaf = "specialWorkspaceOut", enabled = true, speed = 5, bezier = "myBezier", style = "fade" })

-- kitty сам делает прозрачным только фон (background_opacity в kitty.conf),
-- поэтому Hyprland его не приглушает — текст остаётся ярким
hl.window_rule({
  name = "kitty-own-opacity",
  match = { class = "^kitty$" },
  opacity = "1.0 override 1.0 override",
})

-- Размытие под панелью, виджетами, меню и уведомлениями (обои и экран блокировки не трогаем)
hl.layer_rule({
  name = "panel-blur",
  match = { namespace = "^(quickshell|qs-widget-.*|qs-master|qs-popups|qs-dock|qs-clipboard|osd|traymenu|sidemusic|desktopmenu|dockappmenu)$" },
  blur = true,
  blur_popups = true,
  ignore_alpha = 0.15,
})

-- Мини-терминалы на рабочем столе (~/.config/hypr/deskterm)
hl.layer_rule({
  name = "deskterm-blur",
  match = { namespace = "^deskterm-frame$" },
  blur = true,
  ignore_alpha = 0.15,
})
