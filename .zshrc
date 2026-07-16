# Check if Zinit is not already installed
# if [[ ! -f ~/.local/share/zinit/zinit.git/zinit.zsh ]]; then
#     mkdir -p ~/.local/share/zinit && cd ~/.local/share/zinit
#     git clone https://github.com/zdharma-continuum/zinit.git ~/.local/share/zinit/
# fi
# typeset -g POWERLEVEL9K_INSTANT_PROMPT=off
# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

source ~/.local/share/zinit/zinit.git/zinit.zsh

# VS Code terminal
[[ -n "$VSCODE_PID" ]] && TERMINAL_ENV="vscode"

# iTerm2
[[ -n "$ITERM_SESSION_ID" ]] && TERMINAL_ENV="iterm2"

# fallback
: ${TERMINAL_ENV:=default}


case "$TERMINAL_ENV" in
  iterm2)
    export POWERLEVEL9K_CONFIG_FILE=$HOME/.p10k/.p10k-iterm2.zsh
    ;;
  vscode)
    export POWERLEVEL9K_CONFIG_FILE=$HOME/.p10k/.p10k-vscode.zsh
    ;;
  *)
    export POWERLEVEL9K_CONFIG_FILE=$HOME/.p10k/.p10k-default.zsh
    ;;
esac

# Q pre block. Keep at the top of this file.
[[ -f "${HOME}/Library/Application Support/amazon-q/shell/zshrc.pre.zsh" ]] && builtin source "${HOME}/Library/Application Support/amazon-q/shell/zshrc.pre.zsh"
# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:/usr/local/bin:$PATH

# zinit plugins
zinit ice depth"1"
zinit light romkatv/powerlevel10k
zinit snippet OMZ::lib/completion.zsh
zinit snippet OMZ::lib/history.zsh
zinit snippet OMZ::lib/key-bindings.zsh
zinit snippet OMZ::lib/theme-and-appearance.zsh
zinit light zsh-users/zsh-autosuggestions
zinit light zsh-users/zsh-completions
zinit light zdharma-continuum/history-search-multi-word
zinit light zsh-users/zsh-syntax-highlighting
zinit light conda-incubator/conda-zsh-completion
zinit light zdharma-continuum/fast-syntax-highlighting
zinit snippet OMZ::plugins/git
zinit snippet OMZ::plugins/aws


bindkey '^[[A' history-substring-search-up
bindkey '^[[B' history-substring-search-down

export AWS_PROFILE=default
export TZ=Asia/Taipei
export PATH=$PATH:/home/ricoli/anaconda3/bin
export _TYPER_STANDARD_TRACEBACK=1
export HF_READ_TOKEN=
export GOOGLE_API_KEY=
export AZURE_OPEN_AI=

if command -v nvidia-smi &> /dev/null; then
  alias nv='watch -n 0.5 nvidia-smi'
else
    alias nv='sudo asitop'

fi

# Override cd to handle ... as ../..
cd() {
  if [[ "$1" == "..." ]]; then
    builtin cd ../..
  else
    builtin cd "$@"
  fi
}

alias gitst='git status'
alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'
alias grep='grep --color=auto'

# !! Contents within this block are managed by 'conda init' !!
# >>> conda initialize >>>
# !! Contents within this block are managed by 'conda init' !!
__conda_setup="$('/Users/Rico/miniconda3/bin/conda' 'shell.zsh' 'hook' 2> /dev/null)"
if [ $? -eq 0 ]; then
    eval "$__conda_setup"
else
    if [ -f "/Users/Rico/miniconda3/etc/profile.d/conda.sh" ]; then
        . "/Users/Rico/miniconda3/etc/profile.d/conda.sh"
    else
        export PATH="/Users/Rico/miniconda3/bin:$PATH"
    fi
fi
unset __conda_setup
# <<< conda initialize <<<
# <<< conda init <<<

[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh

### Added by Zinit's installer
if [[ ! -f $HOME/.local/share/zinit/zinit.git/zinit.zsh ]]; then
    print -P "%F{33} %F{220}Installing %F{33}ZDHARMA-CONTINUUM%F{220} Initiative Plugin Manager (%F{33}zdharma-continuum/zinit%F{220})…%f"
    command mkdir -p "$HOME/.local/share/zinit" && command chmod g-rwX "$HOME/.local/share/zinit"
    command git clone https://github.com/zdharma-continuum/zinit "$HOME/.local/share/zinit/zinit.git" && \
        print -P "%F{33} %F{34}Installation successful.%f%b" || \
        print -P "%F{160} The clone has failed.%f%b"
fi

source "$HOME/.local/share/zinit/zinit.git/zinit.zsh"
autoload -Uz _zinit
(( ${+_comps} )) && _comps[zinit]=_zinit

# Load a few important annexes, without Turbo
# (this is currently required for annexes)
zinit light-mode for \
    zdharma-continuum/zinit-annex-as-monitor \
    zdharma-continuum/zinit-annex-bin-gem-node \
    zdharma-continuum/zinit-annex-patch-dl \
    zdharma-continuum/zinit-annex-rust

### End of Zinit's installer chunk

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ -f ${POWERLEVEL9K_CONFIG_FILE} ]] && source ${POWERLEVEL9K_CONFIG_FILE}

[ -f "$HOME/.local/bin/env" ] && . "$HOME/.local/bin/env"
