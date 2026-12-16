{
  imports = [
    ../../modules/default.nix
    ../../modules/netbird.nix
    ./hardware-configuration.nix
  ];

  networking.hostName = "odysseus";
  networking.wireless.enable = true;

  boot.initrd.kernelModules = [ "i915" ];
}
