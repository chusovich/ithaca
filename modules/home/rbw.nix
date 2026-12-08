{ pkgs, lib, ... }:

{
  programs.rbw = {
    enable = true;
    package = pkgs.rbw;
  };

  xdg.configFile."rbw/config.json".source =
    (pkgs.formats.json { }).generate "rbw-config.json" {
      email = "calebmhusovich@gmail.com";
      base_url = "https://vaultwarden.apps.husovich.com";
      lock_timeout = 3600;
      pinentry = lib.getExe pkgs.pinentry-gnome3;
    };

  programs.fzf = {
    enable = true;
    enableBashIntegration = true;
  };

  programs.bash.initExtra = ''
    rbwp() {
      local name
      name=$(rbw list | fzf) || return
      rbw get "$name" | wl-copy
    }
  '';

  home.packages = with pkgs; [
    wl-clipboard
  ];
}
