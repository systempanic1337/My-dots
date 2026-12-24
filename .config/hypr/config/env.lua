hl.env("XDG_CURRENT_DESKTOP", "Hyprland")
hl.env("XDG_SESSION_TYPE", "wayland")
hl.env("XDG_SESSION_DESKTOP", "Hyprland")

-- Тёмная тема для Qt-приложений (qt5ct/qt6ct)
hl.env("QT_QPA_PLATFORMTHEME", "qt5ct")

-- Драйвер NVIDIA (RTX 5070)
hl.env("LIBVA_DRIVER_NAME", "nvidia")
hl.env("__GLX_VENDOR_LIBRARY_NAME", "nvidia")
hl.env("NVD_BACKEND", "direct")

-- Курсор: W11 Cursors Concept (Jepri Creations)
hl.env("XCURSOR_THEME", "Win11-Dark")
hl.env("XCURSOR_SIZE", "32")
