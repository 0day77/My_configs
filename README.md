# My_configs
configs for vim, neovim, kitty ..., and others
0DAY
wget https://github.com/neovim/neovim/releases/download/v0.10.0/nvim-linux64.tar.gz
 3476  ls
 3477  tar -xzf nvim-linux64.tar.gz
 3478  ls
 3479  mv nvim-linux64 ~/.local/
 3480  ln -sf ~/.local/nvim-linux64/bin/nvim ~/.local/bin/nvim
 3481  nvim --version
sudo apt install nodejs npm
cd ~/.local/share/nvim/lazy/markdown-preview.nvim/app
npm install
npm run build
