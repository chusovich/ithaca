{ pkgs, ... }:

{
  imports = [
    ./modules/home/alacritty.nix
  ];

  home.username = "calebh-work";
  home.homeDirectory = "/home/calebh-work";

  home.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
  ];

  programs.git = {
    enable = true;
    settings.user = {
      name = "Caleb Husovich";
      email = "cmh@dsautomation.com";
    };
  };

  programs.gh.enable = true;

  home.stateVersion = "25.05";
}
