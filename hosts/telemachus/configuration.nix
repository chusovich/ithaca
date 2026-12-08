{
  imports = [
    ../../modules/default.nix
    ./hardware-configuration.nix
  ];

  networking.hostName = "telemachus";

  services.gnome.gnome-remote-desktop.enable = true;

  networking.firewall.interfaces."tailscale0".allowedTCPPorts = [ 3389 ];
  
  # VMware guest integration
  virtualisation.vmware.guest.enable = true;

  # Enable the VMware display driver
  services.xserver.videoDrivers = [ "vmware" ];
}
