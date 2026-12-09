{ pkgs, ... }:
let
  themeName = "tokyo-night";

  theme = pkgs.runCommand "plymouth-${themeName}" {
    nativeBuildInputs = [ pkgs.imagemagick ];
  } ''
    dir=$out/share/plymouth/themes/${themeName}
    mkdir -p $dir

    sed "s|@IMAGE_DIR@|$dir|g" ${./tokyo-night.plymouth} > $dir/${themeName}.plymouth
    cp ${./tokyo-night.script} $dir/${themeName}.script
    cp ${pkgs.nixos-icons}/share/icons/hicolor/256x256/apps/nix-snowflake.png $dir/logo.png

    magick -size 240x6 xc:'#414868' $dir/progress_box.png
    magick -size 240x6 xc:'#7aa2f7' $dir/progress_bar.png
  '';
in
{
  boot.plymouth = {
    enable = true;
    theme = themeName;
    themePackages = [ theme ];
  };

  boot.consoleLogLevel = 0;
  boot.loader.timeout = 1;
  boot.kernelParams = [
    "quiet"
    "splash"
    "loglevel=3"
    "udev.log_level=3"
    "vt.global_cursor_default=0"
    "rd.systemd.show_status=false"
  ];
}
