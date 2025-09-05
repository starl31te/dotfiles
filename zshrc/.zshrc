# Enable colors autoload -U colors && colors

# Auto complete
zmodload zsh/complist
autoload -Uz compinit
zstyle ':completion:*' menu select
compinit
_comp_options+=(globdots)

bindkey -M menuselect 'H' vi-backward-char
bindkey -M menuselect 'K' vi-up-line-or-history
bindkey -M menuselect 'L' vi-forward-char
bindkey -M menuselect 'J' vi-down-line-or-history


# History configs
HIST_STAMPS="%d/%m/%Y"
HISTFILE=~/.cache/zsh/hist
HISTSIZE=10000
SAVEHIST=10000
unsetopt beep
setopt HIST_IGNORE_DUPS     # Don't save consecutive duplicate commands
setopt SHARE_HISTORY        # Share history between all running shells
setopt INC_APPEND_HISTORY   #Immediately append to the history file, don't wait for not just when a term is killed
bindkey -e


# Git prompt
autoload -Uz vcs_info
zstyle ':vcs_info:*' enable git
zstyle ':vcs_info:*' check-for-changes true
zstyle ':vcs_info:git:*' formats '-[%F{white}git://%B%F{white}%b%u%c%f]-'
zstyle ':vcs_info:git:*' actionformats ' -[%F{white}git://%B%F{white}%b%F{yellow}|%a%u%c%f]-'
zstyle ':vcs_info:*' unstagedstr ' %F{red}✗'
zstyle ':vcs_info:*' stagedstr ' %F{green}✔'

precmd_vcs_info() { vcs_info }
precmd_functions+=( precmd_vcs_info )
setopt PROMPT_SUBST


# Prompt
PROMPT='%F{white}┌ %B%F{cyan}%n%f%b%F{white} - %F{white}(%B%F{blue}%~%f%b%F{white})${vcs_info_msg_0_}%f%b
%F{white}└>%f '


# Usability
setopt AUTO_CD


#
export PATH="$PATH:/opt/nvim-linux-x86_64/bin"
export PATH="$PATH:$HOME/.local/bin"
export EDITOR='nvim'


[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh
source ~/.zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
source ~/.zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.plugin.zsh

# Aliases
alias vim=nvim
alias ls='ls --color=auto'
alias grep='grep --color=auto'
alias dc='cd'
alias ..='cd ..'
alias .='cd -'
alias rm='trash'
alias rmf='command rm'
alias s='kitten ssh'
