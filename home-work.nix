{ ... }:

{
  imports = [
    ./modules/home/terminal.nix
    ./modules/home/codex.nix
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

  programs.mcp.enable = true;

  home.stateVersion = "25.05";
}
