{
  config,
  pkgs,
  lib,
  inputs,
  ...
}:
{
  imports =
    inputs.nix-wire.lib.autoImportExcept ./. [
      "stylix"
      "hyprland"
    ]
    ++ [ inputs.sops-nix.homeManagerModules.sops ];

  home.stateVersion = "25.05";
  fonts.fontconfig.enable = true;

  sops = {
    age.keyFile = "${config.home.homeDirectory}/.config/sops/age/keys.txt";
    defaultSopsFile = ../../secrets/keys.yaml;
  };

  # Standalone HM evaluates its own pkgs, so unfree/insecure permissions
  # live here; on NixOS (submodule) they must come from the system config
  # or HM's disabled nixpkgs module fails its assertion.
  nixpkgs.config = lib.mkIf (!config.submoduleSupport.enable) {
    allowUnfree = true;
    # tmate: no upstream release since 2019-11 (CVE-2018-19387) but still used
    permittedInsecurePackages = [ "tmate-unstable-2022-08-07" ];
  };

  nix.package = lib.mkDefault pkgs.nix;
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  programs.home-manager.enable = true;
}
