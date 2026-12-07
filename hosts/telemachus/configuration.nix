{ config, lib, pkgs, ... }:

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

  # The vmblock FUSE helper daemonizes itself, so mask the generated mount unit
  systemd.units."run-vmblock\\x2dfuse.mount".enable = lib.mkForce false;
  systemd.services.vmware-vmblock-fuse = {
    description = "VMware vmblock fuse mount";
    documentation = [ "https://github.com/vmware/open-vm-tools/blob/master/open-vm-tools/vmblock-fuse/design.txt" ];
    unitConfig.ConditionVirtualization = "vmware";
    wantedBy = [ "multi-user.target" ];
    serviceConfig = {
      Type = "forking";
      ExecStartPre = "${pkgs.coreutils}/bin/mkdir -p /run/vmblock-fuse";
      ExecStart = "${config.virtualisation.vmware.guest.package}/bin/vmware-vmblock-fuse -o subtype=vmware-vmblock,default_permissions,allow_other /run/vmblock-fuse";
      ExecStop = "${pkgs.util-linux}/bin/umount /run/vmblock-fuse";
    };
  };
}
