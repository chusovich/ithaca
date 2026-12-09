{ pkgs, ... }:

{
  home.packages = [ pkgs.nerd-fonts.jetbrains-mono ];

  programs.alacritty = {
    enable = true;

    theme = "andromeda";
    # theme = "tokyo_night";

    settings = {
      font = {
        normal.family = "JetBrainsMono Nerd Font";
        size = 12;
      };

      window = {
        padding = { x = 10; y = 10; };
        decorations = "None";
      };

      scrolling.history = 10000;

      cursor.style.shape = "Beam";
    };
  };

  xdg.terminal-exec = {
    enable = true;
    settings.default = [ "Alacritty.desktop" ];
  };

  programs.starship.enable = true;

  programs.yazi = {
    enable = true;
    shellWrapperName = "y";
    settings.opener.edit = [
      {
        run = "hx %s";
        block = true;
        for = "unix";
      }
    ];
  };

  programs.zellij = {
    enable = true;

    settings.default_layout = "minimal";

    layouts.minimal = ''
      layout {
        pane size=1 borderless=true {
          plugin location="zellij:tab-bar"
        }
        pane
      }
    '';
  };
}
