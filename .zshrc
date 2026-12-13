source ~/misc/exports
export ZSH="$HOME/.oh-my-zsh"

ZSH_THEME=""  # own prompt and colors: ~/misc/theme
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

# zsh-vi-mode takes ctrl-r in insert mode; give it back to fzf
zvm_after_init_commands+=('bindkey -M viins "^R" fzf-history-widget')

source $ZSH/oh-my-zsh.sh

# nvm + ng after oh-my-zsh: nvm's bash_completion runs its own compinit
# if none ran yet, which would make zsh run compinit twice.
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

# Angular CLI completion, cached: ng is slow to start (13s on WSL).
# Skipped where ng isn't installed. Delete the cache file after upgrading ng.
if command -v ng >/dev/null; then
  ng_comp="${XDG_CACHE_HOME:-$HOME/.cache}/zsh/ng-completion.zsh"
  [[ -s $ng_comp ]] || { mkdir -p "${ng_comp:h}"; ng completion script >| "$ng_comp" }
  source "$ng_comp"
  unset ng_comp
fi

# edit current command in $EDITOR with ^V (vi normal mode)
autoload -U edit-command-line
zle -N edit-command-line
bindkey -M vicmd "^V" edit-command-line
bindkey -v

command -v zoxide >/dev/null && eval "$(zoxide init zsh)"

# load misc
source ~/misc/functions
source ~/misc/aliases
source ~/misc/theme
source ~/.config/broot/launcher/bash/br

# machine-specific config (not tracked)
[[ -f ~/.zshrc.local ]] && source ~/.zshrc.local
