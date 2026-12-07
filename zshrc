################################################################################
#                                                                              #
#  SETUP                                                                       #
#                                                                              #
################################################################################

# Increase ulimit for e.g. Rust
ulimit -n 4096

# Load Brew
eval $(/opt/homebrew/bin/brew shellenv)

# Load Cargo/Rust
. "$HOME/.cargo/env"

# Load Starship
eval "$(starship init zsh)"

# Load Fast Node Manager
eval "$(fnm env)"

################################################################################
#                                                                              #
#  Functions                                                                   #
#                                                                              #
################################################################################

function emoji_bump {
  npm version "$1" -m '🚢 %s'
}

function back-to-main {
  local branch
  branch=$(git branch --show-current) || return

  if [[ -z "$branch" ]]; then
    echo "Not currently on a branch"
    return 1
  fi

  if [[ "$branch" == "main" ]]; then
    echo "Already on main"
    git pull
    return
  fi

  git checkout main &&
    git pull &&
    git branch -d "$branch"
}

################################################################################
#                                                                              #
#  Load profile                                                                #
#                                                                              #
################################################################################

source ~/.profile

################################################################################
#                                                                              #
#  Alias                                                                       #
#                                                                              #
################################################################################

alias cat='bat --paging=never --style=plain --theme=ansi'
alias jq='jaq'
alias less='bat --paging=always --style=plain --theme=ansi'
alias ls='eza --all --git --group-directories-first --icons --long'
