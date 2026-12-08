{ inputs, ... }:

{
  home-manager.useGlobalPkgs = true;
  home-manager.useUserPackages = true;
  home-manager.extraSpecialArgs = { inherit inputs; };
  home-manager.users.calebh = import ../home.nix;
  home-manager.users.calebh-work = import ../home-work.nix;
}
