#                                    _       _     _
#   ___ _ ____   __ __   ____ _ _ __(_) __ _| |__ | | ___  ___
#  / _ \ '_ \ \ / / \ \ / / _` | '__| |/ _` | '_ \| |/ _ \/ __|
# |  __/ | | \ V /   \ V / (_| | |  | | (_| | |_) | |  __/\__ \
#  \___|_| |_|\_/     \_/ \__,_|_|  |_|\__,_|_.__/|_|\___||___/
#
# ----------------------------------------------------------------------------

## // Path settings //
# Set opencode to path
export PATH=/home/ricky/.opencode/bin:$PATH
# Set local script resource to path
export PATH="$HOME/.local/bin:$PATH"
# Set Cargo to PATH
export PATH="$HOME/.cargo/bin:$PATH"
# pnpm
export PNPM_HOME="$HOME/.local/share/pnpm"
case ":$PATH:" in
*":$PNPM_HOME:"*) ;;
*) export PATH="$PNPM_HOME:$PATH" ;;
esac
# XDG_CONFIG_HOME
export XDG_CONFIG_HOME="$HOME/.config"
# XDG User dirs
[ -f "${HOME}/.config/user-dirs.dirs" ] && source "${HOME}/.config/user-dirs.dirs"
## --------------------------------------------

# # Log yazi --> uncomment, if needed or use as 1-time-cmd
# export YAZI_LOG=debug

# Set nvm to shell
source /usr/share/nvm/init-nvm.sh

# zoxide config
export _ZO_ECHO='1'
eval "$(zoxide init zsh)"

# Set Nvim to standard & sudo editor
export EDITOR=nvim
export SUDO_EDITOR=nvim
export SYSTEMD_EDITOR=nvim

# Standard DIR for eza (LS_COLORS)
export EZA_CONFIG_DIR="$HOME/.config/eza"


