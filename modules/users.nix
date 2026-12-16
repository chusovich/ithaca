{ ... }:

{
  users.users.calebh = {
    isNormalUser = true;
    description = "Caleb Husovich";
    extraGroups = [ "networkmanager" "wheel" "dialout" ];
  };

  users.users.calebh-work = {
    isNormalUser = true;
    description = "Caleb Husovich (work)";
    extraGroups = [ "networkmanager" "netbird-work" ];
  };
}
