{
  description = "Development environment for Sisyphus";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
  };

  outputs =
    { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; };
    in
    {
      devShells.${system}.default = pkgs.mkShellNoCC {
        packages = with pkgs; [
          picocom
          mesen
          cc65
          verible
          veridian
          clang-tools
        ];

        shellHook = ''
          echo "Entered Sisyphus dev environment (cc65, mesen, picocom)"
        '';
      };
    };
}
