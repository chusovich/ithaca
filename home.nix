{ inputs, config, pkgs, ... }:

{
  imports = [
    inputs.zen-browser.homeModules.beta
    ./modules/home/helixnotes.nix
    ./modules/home/terminal.nix
    ./modules/home/opencode.nix
    ./modules/home/helix.nix
    ./modules/home/adguardian.nix
    ./modules/home/rbw.nix
  ];

  programs.zen-browser.enable = true;
  programs.bash.enable = true;
  programs.alacritty.theme = "dark_pride";

  dconf.settings."org/gnome/desktop/a11y/applications" = {
    screen-keyboard-enabled = true;
  };

  programs.git = {
    enable = true;
    settings.user = {
      name = "Caleb Husovich";
      email = "calebmhusovich@gmail.com";
    };
  };

  programs.gh = {
    enable = true;
    settings = {
      version = 1;
      git_protocol = "https";
      prompt = "enabled";
      prefer_editor_prompt = "disabled";
      aliases.co = "pr checkout";
      clipboard = "enabled";
      color_labels = "disabled";
      accessible_colors = "disabled";
      accessible_prompter = "disabled";
      spinner = "enabled";
    };
  };

  # Set home directory and username
  home.username = "calebh";
  home.homeDirectory = "/home/calebh";

  home.packages = with pkgs; [
    vscodium
    chromium
    helixnotes
  ];

  home.stateVersion = "26.11";
}
