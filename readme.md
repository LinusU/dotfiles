# Linus' dotfiles

My personal dotfiles for configuring my working environment.

## Setup

Clone this repo into `~/.dotfiles`, install required packages from [Brew](https://brew.sh), setup [Secretive](https://github.com/maxgoedjen/secretive) & [1Password](https://1password.com), and then symlink in the files.

```bash
git clone git@github.com:LinusU/dotfiles.git ~/.dotfiles

brew install bat eza fd fnm jaq macos-trash ripgrep starship
brew install --cask 1password secretive

# Create the key in Secretive, then symlink the public key
ln -s ~/Library/Containers/com.maxgoedjen.Secretive.SecretAgent/Data/PublicKeys/aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa.pub ~/.dotfiles/git.pub

# Login in 1Password, then setup the SSH config
ln -s ~/.dotfiles/sshconfig ~/.ssh/config

ln -s ~/.dotfiles/zshrc ~/.zshrc
ln -s ~/.dotfiles/gitconfig ~/.gitconfig
```
