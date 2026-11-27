# Path to your oh-my-zsh configuration.
ZSH=$HOME/.oh-my-zsh

# Set name of the theme to load.
# Look in ~/.oh-my-zsh/themes/
# Optionally, if you set this to "random", it'll load a random theme each
# time that oh-my-zsh is loaded.
ZSH_THEME="agnoster-alternative"

# Example aliases
# alias zshconfig="mate ~/.zshrc"
# alias ohmyzsh="mate ~/.oh-my-zsh"

# Set to this to use case-sensitive completion
# CASE_SENSITIVE="true"

# Uncomment this to disable bi-weekly auto-update checks
# DISABLE_AUTO_UPDATE="true"

# Uncomment to change how often before auto-updates occur? (in days)
# export UPDATE_ZSH_DAYS=13

# Uncomment following line if you want to disable colors in ls
# DISABLE_LS_COLORS="true"

# Uncomment following line if you want to disable autosetting terminal title.
# DISABLE_AUTO_TITLE="true"

# Uncomment following line if you want to disable command autocorrection
# DISABLE_CORRECTION="true"

# Uncomment following line if you want red dots to be displayed while waiting for completion
# COMPLETION_WAITING_DOTS="true"

# Uncomment following line if you want to disable marking untracked files under
# VCS as dirty. This makes repository status check for large repositories much,
# much faster.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Which plugins would you like to load? (plugins can be found in ~/.oh-my-zsh/plugins/*)
# Custom plugins may be added to ~/.oh-my-zsh/custom/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
plugins=(
  battery
  brew
  colored-man-pages
  git
  npm
  sublime
  safe-paste
  sudo
  zsh-autosuggestions
  zsh-syntax-highlighting
  fast-syntax-highlighting
  #zsh-autocomplete
)

source $ZSH/oh-my-zsh.sh

# Customize to your needs...
alias netstat_osx="sudo lsof -i -P"
alias mkdir="mkdir -p"
alias npme="npm --registry registry.npmjs.eu"
alias npmls="npm ls --depth=0"
alias vlc='/Applications/VLC.app/Contents/MacOS/VLC'
alias flushdns='dscacheutil -flushcache;sudo killall -HUP mDNSResponder;say flushed'
alias locked='lsof +c 0 | grep "\.Trash"'
alias sshaddkey='find ~/.ssh -maxdepth 1 -type f -name "id_*" ! -name "*.pub" ! -name "*.ppk" -exec ssh-add --apple-use-keychain {} \;'
alias cl='claude'
alias clr='claude --resume'

# Load rbenv automatically
#eval "$(rbenv init - zsh)"

# Load pyenv automatically
export PYENV_ROOT="$HOME/.pyenv"
[[ -d $PYENV_ROOT/bin ]] && export PATH="$PYENV_ROOT/bin:$PATH"
eval "$(pyenv init - zsh)"

