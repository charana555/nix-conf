{
  flake,
  lib,
  pkgs,
  ...
}:
{
  imports = [
    flake.inputs.stylix.homeModules.stylix
    ./config.nix
    ./cli-only.nix
  ];

  # starship palette is derived manually in starship.nix
  config.stylix.targets.starship.enable = lib.mkForce false;

  # btop theme derivation requires x86_64-linux builder
  config.stylix.targets.btop.enable = !pkgs.stdenv.hostPlatform.isDarwin;
}
