{
  flake,
  pkgs,
  ...
}:
{
  home-manager.sharedModules = [
    flake.homeModules.default
  ];

  # Backup conflicting home files instead of failing activation
  home-manager.backupFileExtension = "backup";

  # tmate ships in the shared HM shell packages; with useGlobalPkgs the
  # permission must live on the system side (HM's nixpkgs options are off)
  nixpkgs.config.permittedInsecurePackages = [ "tmate-unstable-2022-08-07" ];

  programs.nix-ld.enable = true;
  services.envfs.enable = true;

  # List-typed override of nix-wire's string-valued mkDefault, which
  # current nixpkgs' listOf str rejects
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  # Enable SSH server
  services.openssh = {
    enable = true;
    settings = {
      PermitRootLogin = "no";
      PasswordAuthentication = true;
    };
  };

  # Kannada script rendering
  fonts.packages = [ pkgs.noto-fonts ];

  environment.systemPackages = with pkgs; [
    bash
    coreutils
    curl
    wget
    git
    gnutar
    gzip
    xz
    xdg-utils
    openssh
  ];
}
