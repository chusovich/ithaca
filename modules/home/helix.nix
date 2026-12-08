{
  programs.helix = {
    enable = true;

    settings = {
      theme = "term16_dark";
      keys.insert = {
        "j" = {
          "k" = "normal_mode";
        };
      };
    };
  };
}
