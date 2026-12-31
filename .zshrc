source "$HOME/.config/zsh/my-zsh"

alias dotfiles='git --git-dir=$HOME/.dotfiles --work-tree=$HOME'

# Add cargo.
export PATH="$HOME/.cargo/bin:$PATH"
# Add n.
# From: curl -L https://bit.ly/n-install | bash
export N_PREFIX="$HOME/n"; [[ :$PATH: == *":$N_PREFIX/bin:"* ]] || PATH+=":$N_PREFIX/bin"
