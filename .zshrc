source "$HOME/.config/zsh/my-zsh"

# Add cargo.
export PATH="$HOME/.cargo/bin:$PATH"
# Add n.
# From: curl -L https://bit.ly/n-install | bash
export N_PREFIX="$HOME/n"; [[ :$PATH: == *":$N_PREFIX/bin:"* ]] || PATH+=":$N_PREFIX/bin"
