## System cmds
alias update='yay -Syu'
alias install='yay -S'
alias search='yay -s'
alias remove='yay -Rns'
alias jhypr='journalctl -u hyprland.service -b --no-pager | fzf --ansi --preview "echo {}" --preview-window=up:3:wrap'
