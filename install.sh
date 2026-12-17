if which nvim >> /dev/null; then
  exit 0
fi

if which brew; then
  brew install neovim
else
  ARCH="$(uname -m)"
  mkdir -p "$HOME/.local/bin"
  curl -fsSL https://github.com/neovim/neovim/releases/latest/download/nvim-linux-x86_64.appimage \
    -o "$HOME/.local/bin/nvim"
  chmod +x "$HOME/.local/bin/nvim"
fi

