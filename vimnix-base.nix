{ pkgs ? import <nixpkgs> {} }:

pkgs.buildEnv {
  name = "vimnix-base";

  paths = with pkgs; [
    git
    fish
    tmux
    vim
  ];
}
