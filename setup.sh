#!/bin/sh

mas_install() {
    if mas list | cut -d " " -f 1 | grep -q "^$1$"; then
        echo "[Installed] App Store app $1 is already installed"
    else
        echo "\n[Installing] App Store app $1"
        mas install "$1" && echo "[Installed] App Store app $1 is installed"
    fi
}

install_homebrew() {
    if ! command -v brew > /dev/null 2>&1; then
        /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    else
        brew update
    fi
    if [ -x /opt/homebrew/bin/brew ]; then
        eval "$(/opt/homebrew/bin/brew shellenv)"
    fi
}

login_github() {
    printf "GitHub setup type (personal/bot) [personal]: "
    read -r gh_mode
    case "${gh_mode:-personal}" in
        bot)
            bot_dir="$HOME/.config/theo-balestra-bot"
            mkdir -p "$bot_dir/hooks" "$HOME/.local/bin"
            ln -sf "$HOME/Dev/personal-configs/theo-balestra-bot/git-credential-helper" "$bot_dir/git-credential-helper"
            ln -sf "$HOME/Dev/personal-configs/theo-balestra-bot/gh" "$HOME/.local/bin/gh"
            ln -sf "$HOME/Dev/personal-configs/theo-balestra-bot/hooks/prepare-commit-msg" "$bot_dir/hooks/prepare-commit-msg"
            git config --global user.name "theo-balestra-bot[bot]"
            git config --global user.email "6348945+theo-balestra-bot[bot]@users.noreply.github.com"
            git config --global core.hooksPath "$bot_dir/hooks"
            git config --global --unset-all credential.https://github.com.helper 2>/dev/null || true
            git config --global credential.https://github.com.helper ""
            git config --global --add credential.https://github.com.helper "$bot_dir/git-credential-helper"
            git config --global --unset-all url.https://github.com/.insteadOf 2>/dev/null || true
            git config --global --add url.https://github.com/.insteadOf "git@github.com:"
            git config --global --add url.https://github.com/.insteadOf "ssh://git@github.com/"
            if [ ! -f "$bot_dir/private-key.pem" ]; then
                echo "Place the bot private key at $bot_dir/private-key.pem"
            fi
            ;;
        personal)
            if gh auth status > /dev/null 2>&1; then
                echo "Already logged in to GitHub CLI"
            else
                gh auth login
                git config --global user.name "Théo Balestra"
                git config --global user.email "theobalestra@me.com"
            fi
            ;;
        *)
            echo "Unknown GitHub setup type: $gh_mode (expected 'personal' or 'bot')"
            return 1
            ;;
    esac
}

install_antigravity() {
    if command -v agy > /dev/null 2>&1; then
        echo "Already have antigravity"
    else
        curl -fsSL https://antigravity.google/cli/install.sh | bash
    fi
}

install_mise() {
    export PATH="$HOME/.local/bin:$PATH"
    if command -v mise > /dev/null 2>&1; then
        echo "Already have mise"
    else
        curl https://mise.run | sh
    fi
}

configure_git() {
    git config --global core.excludesfile "$HOME/Dev/personal-configs/.gitignore_global"
    git config --global core.pager "diff-so-fancy | less --tabs=4 -RF"
    git config --global interactive.diffFilter "diff-so-fancy --patch"
    git config --global color.ui true
    git config --global color.diff-highlight.oldNormal "red bold"
    git config --global color.diff-highlight.oldHighlight "red bold 52"
    git config --global color.diff-highlight.newNormal "green bold"
    git config --global color.diff-highlight.newHighlight "green bold 22"
    git config --global color.diff.meta "11"
    git config --global color.diff.frag "magenta bold"
    git config --global color.diff.func "146 bold"
    git config --global color.diff.commit "yellow bold"
    git config --global color.diff.old "red bold"
    git config --global color.diff.new "green bold"
    git config --global color.diff.whitespace "red reverse"
}

source_zsh() {
    if [ "$SOURCE_ZSH" = "1" ]; then
        line='source $HOME/Dev/personal-configs/.zshrc'
        grep -qxF "$line" ~/.zshrc 2>/dev/null || echo "$line" >> ~/.zshrc
        profile_line='source $HOME/Dev/personal-configs/.zprofile'
        grep -qxF "$profile_line" ~/.zprofile 2>/dev/null || echo "$profile_line" >> ~/.zprofile
    fi
}

link_vimrc() {
    ln -sf "$HOME/Dev/personal-configs/.vimrc" ~/.vimrc
}

link_sublime() {
    sublime_dir="$HOME/Library/Application Support/Sublime Text"
    target="$sublime_dir/Packages/User"
    mkdir -p "$sublime_dir/Packages"
    if [ -d "$target" ] && [ ! -L "$target" ]; then
        mv "$target" "$sublime_dir/previous-user-packages.bak"
    fi
    ln -sfn "$HOME/Dev/personal-configs/sublime/User" "$target"
}

link_mise() {
    mkdir -p "$HOME/.config/mise"
    ln -sf "$HOME/Dev/personal-configs/mise/config.toml" "$HOME/.config/mise/config.toml"
}

link_antigravity() {
    mkdir -p "$HOME/.gemini"
    ln -sf "$HOME/Dev/personal-configs/antigravity/GEMINI.md" "$HOME/.gemini/GEMINI.md"
}

configure_macos() {
    defaults write com.apple.dock autohide -bool true
    defaults write NSGlobalDomain AppleShowAllExtensions -bool true
    defaults write com.apple.finder AppleShowAllFiles -bool true
    defaults write NSGlobalDomain KeyRepeat -int 2
    defaults write NSGlobalDomain InitialKeyRepeat -int 15
    defaults write NSGlobalDomain com.apple.swipescrolldirection -bool false
    killall Dock
    killall Finder
}

install_homebrew
install_antigravity

HOMEBREW_NO_AUTO_UPDATE=1 brew install \
    bat \
    cmake \
    diff-so-fancy \
    ffmpeg \
    gh \
    htop \
    jq \
    lsd \
    mas \
    mkcert \
    jandedobbeleer/oh-my-posh/oh-my-posh \
    sdl3 \
    tree \
    watch \
    watchman \
    zsh-autosuggestions

HOMEBREW_NO_AUTO_UPDATE=1 brew install --cask \
    1password \
    1password-cli \
    discord \
    font-hack-nerd-font \
    ghostty \
    google-chrome \
    ngrok \
    orbstack \
    postman \
    rex-app \
    spotify \
    stats \
    sublime-merge \
    sublime-text \
    tableplus

# mas_install 441258766 #Magnet
# mas_install 1276493162 #Remarkable

login_github
configure_git
configure_macos
install_mise

source_zsh
link_vimrc
link_sublime
link_mise
link_antigravity
mise install
