# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi
source ~/.setup/powerlevel10k/powerlevel10k.zsh-theme
[[ -r ~/.p10k.zsh ]] && source ~/.p10k.zsh
# ~/.zshrc
export PATH="$HOME/.local/bin:$PATH"
alias ll='ls -l --color=auto'
alias gs='git status'

# export cursor settings
export XCURSOR_THEME=whiteclass
export XCURSOR_SIZE=14

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# aliases
alias ze='nvim ~/.zshrc'
alias src='source ~/.zshrc'
alias he='nvim ~/.config/hypr/hyprland.conf'
alias hr='hyprctl reload'
alias ke='nvim ~/.config/kitty/kitty.conf'
alias we='nvim ~/.config/waybar/config.jsonc'
alias ws='nvim ~/.config/waybar/style.css'
alias ve='nvim ~/.vimrc'
alias nve='nvim ~/.config/nvim/init.lua'
alias fe='cd ~/.mozilla/firefox/kz6ne3t8.default-release/chrome/'
alias td='nvim ~/documents/chenny/to-do.md'
alias uva='cd ~/documents/uva_fall_2025'
alias wifi='nmcli device wifi list'
alias hpc='TERM=xterm-256color ssh czs3xe@login.hpc.virginia.edu'
alias notes='cd ~/documents/chenny/main\ notes'
alias pe='nvim ~/.p10k.zsh'
alias wallpaper='nvim ~/.config/hypr/hyprpaper.conf'
alias bat='upower -i $(upower -e | grep BAT) | grep percentage'
alias latex='cd ~/documents/latex'
alias snip='nvim ~/.config/nvim/after/plugin/luasnip-tex.lua'
alias polymer='zathura ~/documents/uva_fall_2025/polymer_physics/textbook.pdf & disown'
alias solidstate='zathura ~/documents/uva_fall_2025/solid_state_physics/textbook.pdf & disown'
alias ss='grim -g "$(slurp)" ~/pictures/.screenshot.png'
alias in='~/.local/bin/zoom-in'
alias ni='~/.local/bin/zoom-out'
alias res='~/.local/bin/zoom-reset'
alias config='/usr/bin/git --git-dir=$HOME/.dotfiles/ --work-tree=$HOME'

