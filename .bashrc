#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

# ble.sh: серые подсказки при вводе (→ принять) и подсветка команд. Настройки: ~/.blerc
[[ -r ~/.local/share/blesh/ble.sh ]] && source -- ~/.local/share/blesh/ble.sh --attach=none

alias ls='ls --color=auto'
alias grep='grep --color=auto'
# Приглашение в две строки:  ╭─ папка  /  ╰─❯   (рамка краснеет, если команда завершилась с ошибкой)
__arrow_prompt() {
    local status=$?
    local c='\[\e[34m\]' r='\[\e[0m\]'                   # главный цвет темы (color4 из kitty/colors.conf)
    [ $status -ne 0 ] && c='\[\e[38;2;255;95;95m\]'      # красный при ошибке
    PS1="\n${c}╭─${r} \[\e[37m\]\w${r}\n${c}╰─❯${r} "
}
PROMPT_COMMAND=__arrow_prompt

[ -f "$HOME/.cargo/env" ] && . "$HOME/.cargo/env"

# fastfetch с крутящимся логотипом Arch (~/.local/bin/archfetch); обычный: command fastfetch
alias fastfetch='$HOME/.local/bin/archfetch'
export PATH="$HOME/.local/bin:$PATH"


# ble.sh включается в самом конце (эта строка должна оставаться последней)
[[ ! ${BLE_VERSION-} ]] || ble-attach
