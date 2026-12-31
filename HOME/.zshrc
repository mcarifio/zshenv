# FUTURE carif: ZDOTDIR=~/.config/zsh

zshrc.bashify() {
    :
}

zshrc.historic() {    
    HISTFILE=~/.zhistory
    HISTSIZE=10000
    SAVEHIST=100000
    setopt SHARE_HISTORY
    setopt HIST_IGNORE_ALL_DUPS
    setopt HIST_IGNORE_SPACE
    setopt HIST_REDUCE_BLANKS
    setopt EXTENDED_HISTORY
}
zshrc.historic

zshrc.emacs() {
    bindkey -e
}
zshrc.emacs

zshrc.zstyle() {
    zstyle :compinstall filename '/home/mcarifio/.zshrc'
}
zshrc.zstyle

zshrc.complete() {
    autoload -Uz compinit bashcompinit
    : compinit; bashcompinit 
} &>/dev/null
zshrc.complete

zshrc.direnv() {
    command? direnv && source <(direnv hook $SHELL)
}
zshrc.direnv



