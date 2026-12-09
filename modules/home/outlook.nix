{ pkgs, lib, ... }:

{
  home.packages = [
    (pkgs.makeDesktopItem {
      name = "outlook";
      desktopName = "Outlook";
      comment = "Microsoft Outlook (web)";
      exec = "${lib.getExe pkgs.chromium} --app=https://outlook.office.com/mail/ --class=outlook";
      icon = "email";
      categories = [ "Network" "Email" ];
      startupWMClass = "outlook";
    })
  ];
}
