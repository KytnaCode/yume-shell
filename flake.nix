{
  description = "yume desktop shell";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";

    quickshell = {
      url = "github:quickshell-mirror/quickshell?ref=v0.3.1";

      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = {
    nixpkgs,
    quickshell,
    ...
  }: let
    systems = ["x86_64-linux"];
    eachSystem = f:
      nixpkgs.lib.genAttrs systems (
        system: f system (import nixpkgs {inherit system;})
      );
  in {
    devShells = eachSystem (system: pkgs: {
      default = pkgs.mkShellNoCC {
        buildInputs =
          (with pkgs; [
            gnumake
          ])
          ++ [
            quickshell.packages.${system}.default
          ];
      };
    });
  };
}
