{ pkgs, ... }:
{

  programs.codex = {
    enable = true;
    enableMcpIntegration = true;
  };

  home.packages = [
    pkgs.bubblewrap
    pkgs.ripgrep
  ];
}
