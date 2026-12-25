{ flake, ... }:
{
  imports = [
    flake.inputs.stylix.nixosModules.stylix
    (flake + /modules/home/stylix/config.nix)
  ];

  config = {
    home-manager.sharedModules = [ { stylix.enableReleaseChecks = false; } ];

    stylix.targets.kmscon.enable = false;
  };
}
