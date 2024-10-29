eval "$(oh-my-posh init zsh --config $HOME/Dev/personal-configs/zsh-theme.omp.json)"

alias ls="lsd"
alias watch="watch "
alias k="kubectl"

export NVM_DIR="$([ -z "${XDG_CONFIG_HOME-}" ] && printf %s "${HOME}/.nvm" || printf %s "${XDG_CONFIG_HOME}/nvm")"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh" # This loads nvm
