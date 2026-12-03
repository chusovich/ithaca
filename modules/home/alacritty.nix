{
  programs.alacritty = {
    enable = true;

    # theme = "andromeda";
    theme = "tokyo_night";

    settings = {
      font = {
        normal.family = "JetBrainsMono Nerd Font";
        size = 11;
      };

      window = {
        padding = { x = 10; y = 10; };
        decorations = "Full";
      };

      scrolling.history = 10000;

      cursor.style.shape = "Beam";
    };
  };

  xdg.terminal-exec = {
    enable = true;
    settings.default = [ "Alacritty.desktop" ];
  };
}
