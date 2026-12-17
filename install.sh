if which nvim >> /dev/null; then
  exit 0
fi

if which brew; then
  brew install neovim
else
  ARCH="$(uname -m)"
  mkdir -p "$HOME/.local/bin"
  mkdir -p "$HOME/.local/opt"
  rm -rf "$HOME/.local/opt/nvim-linux-$ARCH"
  rm "$HOME/.local/bin/nvim"

  curl -fsSL https://github.com/neovim/neovim/releases/latest/download/nvim-linux-$ARCH.tar.gz \
    | tar -C "$HOME/.local/opt" -xzf -

  ln -s "$HOME/.local/opt/nvim-linux-$ARCH/bin/nvim" "$HOME/.local/bin/nvim"
fi

