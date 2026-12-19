bindkey -e

export EDITOR=nvim
export DOTFILES_PREFIX="$HOME/.dotfiles"
ZSH_CONFIG="$HOME/.config/zsh"

# history configuration
HISTFILE=$HOME/.zsh_history
HISTSIZE=99999
SAVEHIST=$HISTSIZE
HISTORY_SUBSTRING_SEARCH_ENSURE_UNIQUE=1
HISTORY_SUBSTRING_SEARCH_FUZZY=1

setopt HIST_FIND_NO_DUPS
setopt SHARE_HISTORY
setopt monitor

# homebrew zsh-completions
FPATH=$(brew --prefix)/share/zsh-completions:$FPATH

autoload -U add-zsh-hook

autoload -Uz compinit
if [[ -n ${ZDOTDIR:-$HOME}/.zcompdump(#qN.mh+24) ]]; then
  compinit -i
else
  compinit -C
fi

# fzf-tab configuration
zstyle ':fzf-tab:*' use-fzf-default-opts yes

# nvm
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"

# pnpm
export PNPM_HOME="/Users/jonathan/Library/pnpm"
case ":$PATH:" in
*":$PNPM_HOME:"*) ;;
*) export PATH="$PNPM_HOME:$PATH" ;;
esac

# go
export GOPATH="$HOME/Developer/go"

# update PATH
export PATH="$HOME/.cache/lm-studio/bin:$HOME/.local/bin:$HOME/.bun/bin:$GOPATH/bin:$HOME/.deno/bin:$PATH"

export BAT_THEME=ansi

# man page colors
export MANPAGER="less -sR --use-color -Dd+r -Du+b"

# Disable fzf Ctrl-T binding
FZF_CTRL_T_COMMAND=""
# Open in tmux popup if on tmux, otherwise use --height mode
export FZF_DEFAULT_OPTS="
  --style minimal
  --ansi
  --bind 'ctrl-c:abort,ctrl-j:accept'
  --border none
  --color pointer:10,header:8
  --cycle
  --height ~100%
  --layout reverse
  --tmux center
  --info hidden
  ${TMUX:+--border sharp}"
FZF_CTRL_R_OPTS="
  --bind 'ctrl-y:execute-silent(echo -n {2..} | pbcopy)+abort'
  --header 'Press CTRL-Y to copy command into clipboard'"

# thef*ck
eval "$(thefuck --alias)"

# zoxide
eval "$(zoxide init zsh)"

# ruby
eval "$(rbenv init - zsh)"

alias oops="fuck"
alias vim="nvim"
alias nvimdiff="nvim -d"
alias ed="nvim"
alias ls="eza -la"
alias ll="eza -la"
alias tree="eza --tree -a"
alias history="fc -l 1"
alias .="cd $HOME/.dotfiles"
alias ai="opencode"

source "$HOME/.config/broot/launcher/bash/br"

source "$ZSH_CONFIG/functions/extras.zsh"
source "$ZSH_CONFIG/functions/git.zsh"
source "$ZSH_CONFIG/functions/jobs.zsh"
source "$ZSH_CONFIG/functions/node.zsh"
source "$ZSH_CONFIG/functions/search.zsh"

source "$ZSH_CONFIG/config.zsh"

PROMPT='%F{cyan}%1~ %F{white}%# '

add-zsh-hook chpwd load-nvmrc
# load-nvmrc

source $(brew --prefix)/share/zsh-fast-syntax-highlighting/fast-syntax-highlighting.plugin.zsh
source "$ZSH_CONFIG/keybinds.zsh"

_lazy_load_plugins() {
  if [[ -z "$_PLUGINS_LOADED" ]]; then
    source <(fzf --zsh)
    source $HOME/.local/share/zsh/plugins/fzf-tab.plugin.zsh
    source $(brew --prefix)/share/zsh-history-substring-search/zsh-history-substring-search.zsh

    if [[ -r "$HOME/.local/share/deja/init.zsh" ]]; then
      source "$HOME/.local/share/deja/init.zsh"
    else
      eval "$(deja init zsh)"
    fi

    _PLUGINS_LOADED=1
  fi
}

export DEJA_CYCLE_KEY='^X'
export DEJA_TOGGLE_KEY=
export DEJA_CYCLE_FUZZY_KEY=
export DEJA_CYCLE_FUZZY_BACK_KEY=
export DEJA_TOGGLE_EMPTY_KEY=
export DEJA_ACCEPT_KEY='^F'
export DEJA_WORD_ACCEPT_KEY=
export DEJA_DISMISS_KEY=

# For interactive shells, set up lazy loading
# Load plugins after first prompt is shown
# For non-interactive shells, load immediately
if [[ $- == *i* ]]; then
  _lazy_load_once() {
    _lazy_load_plugins
    add-zsh-hook -d precmd _lazy_load_once
    unfunction _lazy_load_once 2>/dev/null
  }
  add-zsh-hook precmd _lazy_load_once
else
  _lazy_load_plugins
fi

source /Users/jonathan/.config/broot/launcher/bash/br
