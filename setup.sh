#!/bin/sh

brew_install() {
    if brew list $1 > /dev/null 2>&1; then
        echo "[Installed] $1 is already installed"
    else
	echo "\n[Installing] $1"
        brew install $1 && echo "[Installed] $1 is installed"
    fi
}

brew_install_cask() {
    if brew list $1 > /dev/null 2>&1; then
        echo "[Installed] $1 is already installed"
    else
        echo "\n[Installing] $1"
        brew install --cask $1 && echo "[Installed] $1 is installed"
    fi
}

mas_install() {
	mas install $1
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

install_nvm() {
    which -s nvm
    if [ $? != 0 ] ; then
        echo "Already have nvm"
    else
        curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.1/install.sh | bash
    fi
}

install_opencode() {
    if type 'opencode' 2>/dev/null | grep -q 'function'
    then
       echo 'opencode already installed'
    else
        curl -fsSL https://opencode.ai/install | bash
    fi
}

source_zsh() {
 	if [ "{$SOURCE_ZSH}" == "1" ]; then
    		echo "source \$HOME/Dev/personal-configs/.zshrc" > ~/.zshrc
    		source ~/.zshrc
	fi
}

install_homebrew

brew_install 1password-cli &
brew_install bat &
brew_install bufbuild/buf/buf &
brew_install diff-so-fancy &
brew_install exercism &
brew_install gh &
brew_install helm &
brew_install htop &
brew_install jq &
brew_install kubernetes-cli &
brew_install lsd &
brew_install mas &
brew_install jandedobbeleer/oh-my-posh/oh-my-posh &
brew_install pnpm &
brew_install protobuf &
brew_install rbenv &
brew_install speedtest_cli &
brew_install stats &
brew_install tree &
brew_install terraform &
brew_install watch &
brew_install watchman &
brew_install yarn &
brew_install zig &
brew_install zsh-autosuggestions

brew_install_cask discord &
brew_install_cask ghostty &
brew_install_cask postman &
brew_install_cask spotify

mas_install 1569813296 & #1Password
mas_install 441258766 & #Magnet
mas_install 1276493162 #Remarkable

login_github
install_nvm
install_opencode

# install jdk: https://download.oracle.com/java/21/latest/jdk-21_macos-aarch64_bin.dmg

source_zsh
