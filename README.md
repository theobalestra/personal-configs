# personal-configs

```sh
SOURCE_ZSH=1 ./setup.sh
```


# ~/.zprofile
eval "$(/opt/homebrew/bin/brew shellenv)"
source ~/.orbstack/shell/init.zsh 2>/dev/null || :
export PATH="$HOME/.local/share/mise/shims:$PATH"
export PATH="/Applications/Sublime Text.app/Contents/SharedSupport/bin:$PATH"
export PATH="/Users/theobalestra/.local/bin:$PATH"