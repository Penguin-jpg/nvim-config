# nvim-config

My personal Neovim config

## Requirements

- [Neovim](https://github.com/neovim/neovim) 0.12.6

## Installation

- Windows

  ```powershell
  Rename-Item -Path $env:LOCALAPPDATA\nvim -NewName $env:LOCALAPPDATA\nvim.bak
  Rename-Item -Path $env:LOCALAPPDATA\nvim-data -NewName  $env:LOCALAPPDATA\nvim-data.bak
  git clone https://github.com/Penguin-jpg/nvim-config $env:LOCALAPPDATA\nvim
  nvim
  git config --global merge.tool codediff
  git config --global mergetool.codediff.cmd 'nvim "$MERGED" -c "CodeDiff --exit-on-close merge \"$MERGED\""'
  git config --global diff.tool codediff
  git config --global difftool.codediff.cmd 'nvim "$LOCAL" "$REMOTE" +"CodeDiff --exit-on-close file $LOCAL $REMOTE"'
  ```

- Unix

  ```shell
  mv ~/.config/nvim ~/.config/nvim.bak
  mv ~/.local/share/nvim ~/.local/share/nvim.bak
  git clone https://github.com/Penguin-jpg/nvim-config ~/.config/nvim
  nvim
  git config --global merge.tool codediff
  git config --global mergetool.codediff.cmd 'nvim "$MERGED" -c "CodeDiff --exit-on-close merge \"$MERGED\""'
  git config --global diff.tool codediff
  git config --global difftool.codediff.cmd 'nvim "$LOCAL" "$REMOTE" +"CodeDiff --exit-on-close file $LOCAL $REMOTE"'
  ```

## Dependency

- apt

  ```shell
  sudo apt install xdg-utils
  ```

- Python

  ```shell
  sudo apt install python3-dev python3-pip python3-venv
  pip install pynvim
  pip install pylatexenc
  pip install pre-commit
  ```

- Node

  ```shell
  npm install -g neovim
  ```

- Cargo

  ```shell
  curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
  rustup update
  cargo install tree-sitter-cli
  ```

- Optional
  - [ripgrep (for live grep)](https://github.com/BurntSushi/ripgrep)
  - [wezterm](https://wezfurlong.org/wezterm/index.html)
