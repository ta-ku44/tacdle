{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    flake-parts = {
      url = "github:hercules-ci/flake-parts";
      inputs.nixpkgs-lib.follows = "nixpkgs";
    };
    # TODO: git-hooksを有効化し、lint・fmt・コミットメッセージ(Conventional Commits)を検証する
    # git-hooks.url = "github:cachix/git-hooks.nix";
  };

  outputs =
    inputs@{ flake-parts, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      # imports = [ inputs.git-hooks.flakeModule ];
      systems = [
        "aarch64-darwin"
        "x86_64-linux"
      ];

      perSystem = { pkgs, ... }: {
        devShells.default = pkgs.mkShellNoCC {
          packages = with pkgs; [
            nodejs_26
            pnpm
            flutter
          ];
        };
      };
    };
}
