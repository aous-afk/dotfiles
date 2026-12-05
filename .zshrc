source ~/misc/exports
export ZSH="$HOME/.oh-my-zsh"

ZSH_THEME="agnoster"
plugins+=(
    fzf
    git
    history-substring-search
    colored-man-pages
    zsh-autosuggestions
    zsh-syntax-highlighting
    zsh-vi-mode
)

[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh
[ -f "$HOME/.cargo/env" ] && . "$HOME/.cargo/env"

[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

# Angular CLI completion (skipped where ng isn't installed)
command -v ng >/dev/null && source <(ng completion script)

source $ZSH/oh-my-zsh.sh

# edit current command in $EDITOR with ^V (vi normal mode)
autoload -U edit-command-line
zle -N edit-command-line
bindkey -M vicmd "^V" edit-command-line
bindkey -v

command -v zoxide >/dev/null && eval "$(zoxide init zsh)"

# load misc
source ~/misc/functions
source ~/misc/aliases
source ~/.config/broot/launcher/bash/br

# machine-specific config (not tracked)
[[ -f ~/.zshrc.local ]] && source ~/.zshrc.local
