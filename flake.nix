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
      devShells.${system}.default = pkgs.mkShell {
        packages = with pkgs; [
          mesen
          cc65
          verible
          veridian
          asm-lsp
        ];

        shellHook = ''
          echo "Entered Sisyphus dev environment (cc65, mesen, picocom)"
        '';
      };
    };
}
