{
  description = "LightX's nix configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    nixpkgs-stable.url = "github:NixOS/nixpkgs/nixos-25.05";

    # Auto-wiring
    nix-wire.url = "github:semi710/nix-wire";
    flake-parts.url = "github:hercules-ci/flake-parts";
    treefmt-nix.url = "github:numtide/treefmt-nix";

    # Home-manager
    home-manager.url = "github:nix-community/home-manager";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";

    # Darwin
    nix-darwin.url = "github:LnL7/nix-darwin";
    nix-darwin.inputs.nixpkgs.follows = "nixpkgs";

    # Secrets
    sops-nix.url = "github:Mic92/sops-nix";
    sops-nix.inputs.nixpkgs.follows = "nixpkgs";

    # Theming
    stylix.url = "github:danth/stylix";
    stylix.inputs.nixpkgs.follows = "nixpkgs";

    # SDDM login theme (dell)
    pixie-sddm = {
      url = "github:xCaptaiN09/pixie-sddm";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Disk management
    disko.url = "github:nix-community/disko";
    disko.inputs.nixpkgs.follows = "nixpkgs";

    # Kernel. Pinned to the July rev (kernel 6.18.38, the rev the root lock
    # used before the Nov bump): every boot of 6.18.65 crashed Hyprland at
    # graphics init regardless of mesa version (26.1.5 and 26.3.1 both fail;
    # both worked on 6.18.38). Unpin only together with a graphics-stack
    # fix for 6.18.65+.
    nix-cachyos-kernel.url = "github:xddxdd/nix-cachyos-kernel/6472f543b68e0b874603ad944419747815cfeb7a";

    # Wayland compositor. Pinned to the pre-bump master rev (0.55.0):
    # 0.55.0 and 0.57.0 both ran fine on this machine, while 0.56.1
    # crashed at backend init on every boot across kernel 6.18.38/65 and
    # mesa 26.1.5/26.3.1 (suspect: hyprland 0.56.x or its aquamarine
    # 0.13.0 on the hybrid-nouveau dGPU). 0.55.0 still reads
    # hyprland.conf. Upgrading past 0.56 requires the lua config
    # migration (0.57+ are conf-less) - do that with a release built on
    # aquamarine >= 0.16.
    hyprland.url = "github:hyprwm/Hyprland/4afc273db287ad4069cc8ab3edff4a09c31d3410";
    hyprland-contrib = {
      url = "github:hyprwm/contrib";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Desktop shell for Hyprland (trial on dell). Follows root nixpkgs so
    # adding it cannot bump the system-wide pin; quickshell git is expected
    # to build against the July qt6 - revisit if it ever breaks.
    caelestia = {
      url = "github:caelestia-dots/shell";
      inputs.nixpkgs.follows = "nixpkgs";
      # caelestia's lock pins quickshell at outfoxxed/quickshell, which moved
      # to quickshell/quickshell and now 401s; follow our pin at the new URL
      inputs.quickshell.follows = "quickshell";
    };

    # Same rev caelestia's lock pins, fetched from the repo's new location
    quickshell = {
      url = "git+https://git.outfoxxed.me/quickshell/quickshell?rev=9b0f339b19057f4731bf3b48293307d7ef241671";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # nix-index database (`,` command)
    nix-index-database.url = "github:nix-community/nix-index-database";
    nix-index-database.inputs.nixpkgs.follows = "nixpkgs";

    # Editor
    nixvim.url = "github:nix-community/nixvim";
    nixvim.inputs.nixpkgs.follows = "nixpkgs";

    nvix.url = "github:semi710/nvix";

    # AI agents via the s-ai flake: the canonical skills, prompts, MCP
    # servers and provider renders live there. s-ai closes over its own
    # agent inputs (opencode, oh-my-openagent, ponytail, workmux skills),
    # so this flake only pins the extra skill sources below.
    # Bump with: `nix flake update s-ai`.
    # git+https (not github:) to dodge unauthenticated GitHub API rate limits
    s-ai.url = "git+https://github.com/semi710/s-ai";
    # one workmux rev everywhere: shell/tmux.nix installs the binary, s-ai
    # symlinks the skills - skew makes `workmux setup` try to overwrite the
    # read-only store symlinks and fail
    s-ai.inputs.workmux.follows = "workmux";

    # opencode skills: diagram generation, frontend design taste
    archify = {
      url = "github:tt-a1i/archify";
      flake = false;
    };

    taste-skill = {
      url = "github:Leonxlnx/taste-skill";
      flake = false;
    };

    # Parallel dev: git worktrees + tmux windows
    workmux.url = "github:raine/workmux";

    # OpenGL wrapper for Nix binaries on non-NixOS Linux
    nixgl.url = "github:nix-community/nixGL";

    # Custom packages (sklauncher, etc.)
    ndots.url = "github:semi710/ndots";

    openagents-control = {
      url = "git+https://github.com/darrenhinde/OpenAgentsControl?rev=ef3836efd659e451b6dbb8eee7d3213ba39f5aec";
      flake = false;
    };

    # zen till https://github.com/NixOS/nixpkgs/issues/327982 is resolved
    # ponytail: git+https (not github:) to dodge unauthenticated GitHub API rate limits
    zen-browser.url = "git+https://github.com/0xc000022070/zen-browser-flake";

    firefox-addons = {
      url = "gitlab:rycee/nur-expressions?dir=pkgs/firefox-addons";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    inputs:
    inputs.nix-wire.mkFlake {
      inherit inputs;
      imports = [ ./parts ];
    };
}
