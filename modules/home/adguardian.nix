{ pkgs, ... }:

{
  home.packages = [ pkgs.adguardian ];

  home.sessionVariables = {
    ADGUARD_IP = "192.168.10.1";
    ADGUARD_PORT = "3000";
    ADGUARD_USERNAME = "admin";
  };
}
