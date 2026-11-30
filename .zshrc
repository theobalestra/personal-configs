HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt appendhistory

if [ -x /opt/homebrew/bin/brew ]; then
	eval "$(/opt/homebrew/bin/brew shellenv)"
fi

export PATH="$HOME/.local/bin:$PATH"
export PATH="/Applications/Sublime Text.app/Contents/SharedSupport/bin:$PATH"

if [ -d "$HOME/vcpkg" ]; then
	export VCPKG_ROOT="$HOME/vcpkg"
	export PATH="$VCPKG_ROOT:$PATH"
fi

eval "$(oh-my-posh init zsh --config $HOME/Dev/personal-configs/zsh-theme.omp.json)"
source $(brew --prefix)/share/zsh-autosuggestions/zsh-autosuggestions.zsh
eval "$(mise activate zsh)"

autoload -Uz compinit && compinit
autoload -U +X bashcompinit && bashcompinit

if command -v terraform > /dev/null 2>&1; then
	complete -o nospace -C "$(command -v terraform)" terraform
fi

alias cat="bat"
alias ls="lsd -a"
alias watch="watch "
alias k="kubectl"
alias dev="cd $HOME/Dev"
alias tree="tree -Ca"

dockersize() {
	docker manifest inspect -v "$1" | jq -c 'if type == "array" then .[] else . end' |  jq -r '[ ( .Descriptor.platform | [ .os, .architecture, .variant, ."os.version" ] | del(..|nulls) | join("/") ), ( [ ( .OCIManifest // .SchemaV2Manifest ).layers[].size ] | add ) ] | join(" ")' | numfmt --to iec --format '%.2f' --field 2 | sort | column -t ;
 }

cd() {
	builtin cd "$@"
	lsd -a
}

c() {
	subl "$HOME/$@"
}

clear_merged_branches() {
    git branch --merged | grep -v "\*" | xargs git branch -d
}

tmpl() {
	local dir="$HOME/Dev/personal-configs/templates/$1"
	if [ -z "$1" ] || [ ! -d "$dir" ]; then
		echo "Usage: tmpl <$(ls "$HOME/Dev/personal-configs/templates" | tr '\n' '|' | sed 's/|$//')>"
		return 1
	fi
	rsync -a --ignore-existing "$dir/" .
}

