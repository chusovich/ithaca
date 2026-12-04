{
  imports = [
    ../../modules/default.nix
    ./hardware-configuration.nix
  ];

  networking.hostName = "telemachus";

  services.gnome.gnome-remote-desktop.enable = true;

  networking.firewall.interfaces."tailscale0".allowedTCPPorts = [ 3389 ];
}
