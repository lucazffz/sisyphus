{
  description = "Development environment for the hw-cc-validation test";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
  };

  outputs = { self, nixpkgs }:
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
        ];

        shellHook = ''
          echo "Entered hw-cc-validation environment (cc65, mesen)"'';
      };
    };
}
