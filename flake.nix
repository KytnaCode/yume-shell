{
  description = "yume desktop shell";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";

    quickshell = {
      url = "github:quickshell-mirror/quickshell?ref=v0.3.2";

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
      default = let
        qs = quickshell.packages.${system}.default.withModules (with pkgs.qt6Packages; [
          qt5compat
          qtsvg
          qtmultimedia
          qtimageformats
        ]);
      in
        pkgs.mkShellNoCC {
          buildInputs =
            (with pkgs; [
              gnumake
            ])
            ++ [
              qs
            ];
        };
    });

    quickshellConfigs = rec {
      default = yume;

      yume = nixpkgs.lib.fileset.toSource {
        root = ./.;
        fileset = nixpkgs.lib.fileset.unions [
          ./common
          ./variants
          ./shell.qml
        ];
      };
    };
  };
}
