{ config, lib, pkgs, ... }:

{
  imports = [
    ../../modules/default.nix
    ./hardware-configuration.nix
  ];

  networking.hostName = "telemachus";

  services.gnome.gnome-remote-desktop.enable = true;

  # System-mode RDP for the login screen. Credentials and TLS are set on the
  # machine with `grdctl --system`, not in this file.
  systemd.services.gnome-remote-desktop.wantedBy = [ "multi-user.target" ];

  # GDM 51.2 checks polkit before creating the remote greeter. Allow only
  # the system RDP daemon, and never a request to log in as a specific user.
  security.polkit.extraConfig = ''
    polkit.addRule(function(action, subject) {
      if (action.id === "org.gnome.displaymanager.displayfactory.manage-user-displays" &&
          subject.user === "gnome-remote-desktop" &&
          subject.system_unit === "gnome-remote-desktop.service" &&
          !action.lookup("user")) {
        return polkit.Result.YES;
      }
    });
  '';

  # Work NetBird network. First connect (run once by hand, setup key kept out of git):
  #   sudo netbird-work up --setup-key-file /var/lib/secrets/netbird-work.key
  services.netbird.clients.work = {
    autoStart = true;
    port = 51820;
  };

  networking.firewall.interfaces."nb-work".allowedTCPPorts = [ 3389 ];
  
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
