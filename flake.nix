{
  description = "Flake to run Obsidian Markdown note-taking app";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs {
          inherit system;
          config = {
            allowUnfree = true;
          };
        };
      in
      {
        packages = {
          default = pkgs.obsidian;
          obsidian = pkgs.obsidian;
        };

        apps.default = {
          type = "app";
          program = "${pkgs.obsidian}/bin/obsidian";
        };

        devShells.default = pkgs.mkShell {
          name = "obsidian-shell";
          buildInputs = [ pkgs.obsidian ];

          shellHook = ''
            echo "Obsidian ready: $(which obsidian)"
          '';
        };
      });
}

