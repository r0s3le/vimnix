{ pkgs ? import <nixpkgs> {} }:

pkgs.buildEnv {
  name = "vimnix-base";

  paths = with pkgs; [
    git
    fish
    tmux
    neovim
    ripgrep
    vimPlugins.nvim-treesitter.withAllGrammars
  ];
}
