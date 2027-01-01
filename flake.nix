{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    flake-parts = {
      url = "github:hercules-ci/flake-parts";
      inputs.nixpkgs-lib.follows = "nixpkgs";
    };
    git-hooks = {
      url = "github:cachix/git-hooks.nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    inputs@{ flake-parts, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      debug = true;

      imports = [ inputs.git-hooks.flakeModule ];
      systems = [
        "aarch64-darwin"
        "x86_64-linux"
      ];
      perSystem = { config, pkgs, ... }: {
        pre-commit = {
          check.enable = true;
          settings.hooks = {
            gitleaks.enabled = true;
          };
        };

        devShells.default = pkgs.mkShellNoCC {
          shellHook = config.pre-commit.shellHook;
          packages = with pkgs; [
            nodejs_26
            pnpm
            flutter
          ];
        };
      };
    };
}
