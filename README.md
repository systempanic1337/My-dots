# My dots

Чёрно-фиолетовое оформление Hyprland: размытие, прозрачные окна, мини-терминалы на рабочем столе.

Автор: **dumpling**

## Скриншоты

![Рабочий стол](screenshots/desktop.webp)

![Терминал, cava и файлы](screenshots/apps.webp)

## Что внутри

| Папка | Что это |
|---|---|
| `.config/hypr` | Hyprland (конфиг на Lua): бинды, рамки, размытие, мониторы |
| `.config/hypr/deskterm` | Мини-окна kitty на рабочем столе: сводка о системе и cava |
| `.config/hypr/scripts` | Скриншоты как в Windows, запуск записи экрана |
| `.config/kitty`, `.bashrc`, `.blerc` | Терминал и строка ввода со стрелкой |
| `.config/gtk-3.0`, `.config/gtk-4.0` | Прозрачные системные приложения с размытием |
| `.config/cava`, `.config/fastfetch` | Эквалайзер и сводка о системе |
| `.config/serpantinum` | Цвета и раскладка панели |
| `firefox` | Тема Firefox: прозрачные панели, белый текст, обои на новой вкладке |
| `.local/share/icons` | Скрипты, которые собирают фиолетовые папки из Adwaita |
| `.local/bin/archfetch` | fastfetch с крутящимся логотипом Arch |

## Нужно установить

Hyprland 0.57+, kitty, quickshell, cava, fastfetch, jq, grim, slurp, satty, wl-clipboard, cliphist, ble.sh, adw-gtk3, librsvg,
шрифты Inter и JetBrainsMono Nerd Font, курсор Win11-Dark.

## Установка

Сначала сохраните свои конфиги, потом скопируйте нужные папки в домашнюю.
Мониторы в `.config/hypr/config/monitors.lua` и `.config/hypr/deskterm/start.sh` указаны мои, поменяйте на свои.
Фиолетовые папки: `~/.local/share/icons/build-adwaita-purple.sh`.

### Firefox

1. Откройте `about:support` и найдите папку профиля.
2. Закройте Firefox и скопируйте в неё `firefox/chrome` и `firefox/user.js`.
3. Положите свои обои в `chrome/wallpaper.jpg`. Самой картинки в репозитории нет, без неё фон будет просто тёмным.

## Основные бинды

| Клавиши | Действие |
|---|---|
| Super + Enter | Терминал |
| Super + D | Приложения |
| Super + F | Firefox |
| Super + E | Файлы |
| Super + Q | Закрыть окно |
| Super + X | Плавающее окно |
| Super + Shift + X | Развернуть |
| Super + Z / Super + Shift + Z | Скрыть окно / вернуть все |
| Super + / | Обои |
| Super + V | Буфер обмена |
| Super + Space | Сменить язык |
| Super + Shift + S | Скриншот области |

## Лицензия

AGPL-3.0. Часть конфигов Hyprland основана на стандартных конфигах панели Serpantinum (AGPL-3.0).
Сама панель — сторонний проект, её кода здесь нет.
