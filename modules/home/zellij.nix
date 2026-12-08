{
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
