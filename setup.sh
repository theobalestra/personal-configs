#!/bin/sh

brew_install() {
    echo "\nInstalling $1"
    if brew list $1 > /dev/null 2>&1; then
        echo "${1} is already installed"
    else
        brew install $1 && echo "$1 is installed"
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

install_nvm() {
    which -s nvm
    if [ $? != 0 ] ; then
        echo "Already have nvm"
    else
        curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.1/install.sh | bash
    fi
}

install_coursier() {
    which -s cs
    if [ $? != 0 ] ; then
        echo "Already have coursier"
    else
       brew_install coursier
       coursier setup
    fi
}

source_zsh() {
    echo "source \$HOME/Dev/personal-configs/.zshrc" > ~/.zshrc
    source ~/.zshrc
}

install_homebrew
# lsd
brew_install lsd
#tree
brew_install tree
# Github
brew_install gh
# oh-my-posh
brew_install jandedobbeleer/oh-my-posh/oh-my-posh
#neovim
brew_install neovim

login_github
install_nvm
install_coursier

# install jdk: https://download.oracle.com/java/21/latest/jdk-21_macos-aarch64_bin.dmg

source_zsh
