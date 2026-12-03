{ inputs, config, pkgs, ... }:

{
  imports = [
    inputs.zen-browser.homeModules.beta
    # or inputs.zen-browser.homeModules.twilight
    # or inputs.zen-browser.homeModules.twilight-official
    ./modules/home/helixnotes.nix
    ./modules/home/alacritty.nix
    ./modules/home/starship.nix
    ./modules/home/opencode.nix
    ./modules/home/helix.nix
    ./modules/home/yazi.nix
    ./modules/home/zellij.nix
    ./modules/home/adguardian.nix
    ./modules/home/rbw.nix
  ];

  programs.zen-browser.enable = true;
  programs.bash.enable = true;

  # Set home directory and username
  home.username = "calebh";
  home.homeDirectory = "/home/calebh";

  home.packages = with pkgs; [
    firefox
    git
    gh
    just
    vscodium
    chromium
    freecad
    kicad
    obsidian
    helixnotes
    bottom
    adwaita-fonts
    jetbrains-mono
    mcp-nixos
  ];

  home.stateVersion = "25.05";
}
