{ pkgs, ... }:

{
  imports = [
    ./modules/home/terminal.nix
    ./modules/home/helix.nix
    ./modules/home/codex.nix
    ./modules/home/teams.nix
    ./modules/home/outlook.nix
    ./modules/home/slack.nix
  ];

  home.username = "calebh-work";
  home.homeDirectory = "/home/calebh-work";

  programs.git = {
    enable = true;
    settings.user = {
      name = "Caleb Husovich";
      email = "cmh@dsautomation.com";
    };
  };

  programs.gh.enable = true;

  programs.alacritty.theme = "oxocarbon";
  programs.bash.enable = true;

  programs.mcp.enable = true;

  home.packages = with pkgs; [
    libreoffice
    vscodium
  ];

  home.stateVersion = "25.05";
}
