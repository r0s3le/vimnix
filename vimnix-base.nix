{ pkgs ? import <nixpkgs> {} }:

pkgs.buildEnv {
  name = "vimnix-base";

  paths = with pkgs; [
    shadow    
    xz
    curl
    git
    bash
    fish
    tmux
    neovim
  ];
}
