{
  inputs,
  pkgs,
  ...
}:
let
  hyprPkgs = inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system};
in
{
  imports = inputs.nix-wire.lib.autoImport ./.;

  hm.wayland.windowManager.hyprland.package = null;
  hm.wayland.windowManager.hyprland.portalPackage = null;
  security.pam.services.hyprlock.text = "auth include login";
  environment.sessionVariables.NIXOS_OZONE_WL = "1";

  programs.hyprland = {
    enable = true;
    package = hyprPkgs.hyprland.override {
      enableXWayland = true;
      withSystemd = true;
    };
    withUWSM = true;
    portalPackage = hyprPkgs.xdg-desktop-portal-hyprland;
  };

  # Root nixpkgs mesa stays coherent with the running kernel; the old
  # hyprland-pin mesa paired the Nov kernel with July userspace, which
  # crashed Hyprland at EGL init once the bumped cachyos kernel booted
  hardware.graphics = {
    package = pkgs.mesa;
    enable32Bit = true;
    package32 = pkgs.pkgsi686Linux.mesa;
  };

  nix.settings = {
    substituters = [
      "https://hyprland.cachix.org"
    ];
    trusted-substituters = [
      "https://hyprland.cachix.org"
    ];
    trusted-public-keys = [
      "hyprland.cachix.org-1:a7pgxzMz7+chwVL3/pzj6jIBMioiJM7ypFP8PwtkuGc="
    ];
  };
}
