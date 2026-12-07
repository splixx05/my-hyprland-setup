#          _              
#  _______| |__  _ __ ___ 
# |_  / __| '_ \| '__/ __|
#  / /\__ \ | | | | | (__ 
# /___|___/_| |_|_|  \___|
#
# ------------------------------------------------------------------------------------

# ----------- Path to main config dirs ------------------- #
export ZSH="$HOME/.zsh"
# ------------------------------------------------------ #

# ----------- Load theme: Starship --------------------- #
export STARSHIP_CONFIG="$HOME/.config/starship/starship.toml"
eval "$(starship init zsh)"
# ------------------------------------------------------ #

# Load zfiles (without src.zsh)
for file in $ZSH/*.zsh; do
  [[ "$file" == "$ZSH/src.zsh" ]] && continue
  [[ -f "$file" ]] && source "$file"
done

# Load zfunctions
for file in $ZSH/functions/*.zsh; do
  [[ -f "$file" ]] && source "$file"
done

# Load zplugins
source "$ZSH/src.zsh"

