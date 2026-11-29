#!/bin/sh

brew_install() {
    if brew list --formula "$1" > /dev/null 2>&1; then
        echo "[Installed] $1 is already installed"
    else
        echo "\n[Installing] $1"
        HOMEBREW_NO_AUTO_UPDATE=1 brew install "$1" && echo "[Installed] $1 is installed"
    fi
}

brew_install_cask() {
    if brew list --cask "$1" > /dev/null 2>&1; then
        echo "[Installed] $1 is already installed"
    else
        echo "\n[Installing] $1"
        HOMEBREW_NO_AUTO_UPDATE=1 brew install --cask "$1" && echo "[Installed] $1 is installed"
    fi
}

mas_install() {
    if mas list | cut -d " " -f 1 | grep -q "^$1$"; then
        echo "[Installed] App Store app $1 is already installed"
    else
        echo "\n[Installing] App Store app $1"
        mas install "$1" && echo "[Installed] App Store app $1 is installed"
    fi
}

install_homebrew() {
    which -s brew
    if [ $? != 0 ] ; then
        # Install Homebrew
        /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    else
        brew update
    fi
}

login_github() {
    if gh auth status > /dev/null 2>&1; then
        echo "Already logged in to GitHub CLI"
    else
        gh auth login
        git config --global user.name "Théo Balestra"
        git config --global user.email "theobalestra@me.com"
    fi
}

install_antigravity() {
  curl -fsSL https://antigravity.google/cli/install.sh | bash
}

install_mise() {
    if command -v mise > /dev/null 2>&1; then
        echo "Already have mise"
    else
        curl https://mise.run | sh
    fi
}

source_zsh() {
 	if [ "$SOURCE_ZSH" = "1" ]; then
    		echo "source \$HOME/Dev/personal-configs/.zshrc" > ~/.zshrc
	fi
}

install_homebrew
install_antigravity

brew_install bat &
brew_install bufbuild/buf/buf &
brew_install cmake &
brew_install diff-so-fancy &
brew_install ffmpeg &
brew_install gh &
brew_install helm &
brew_install htop &
brew_install jq &
brew_install kubernetes-cli &
brew_install lsd &
brew_install mas &
brew_install mkcert &
brew_install jandedobbeleer/oh-my-posh/oh-my-posh &
brew_install sdl3 &
brew_install tree &
brew_install hashicorp/tap/terraform &
brew_install watch &
brew_install watchman &
brew_install zig &
brew_install zsh-autosuggestions

wait

brew_install_cask 1password-cli &
brew_install_cask discord &
brew_install_cask ghostty &
brew_install_cask ngrok &
brew_install_cask orbstack &
brew_install_cask postman &
brew_install_cask spotify &
brew_install_cask stats

wait

mas_install 1569813296 & #1Password
mas_install 441258766 & #Magnet
mas_install 1276493162 #Remarkable

wait

login_github
install_mise

# install jdk: https://download.oracle.com/java/21/latest/jdk-21_macos-aarch64_bin.dmg

source_zsh
