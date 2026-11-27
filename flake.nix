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
        qtEnv = with pkgs.qt6;
          env "qt-custom-${qtbase.version}" [
            qtdeclarative
            qt5compat
            qtsvg
            qtpositioning
            qtbase
          ];
      in
        pkgs.mkShellNoCC {
          buildInputs =
            (with pkgs; [
              gnumake
            ])
            ++ [
              qtEnv
              quickshell.packages.${system}.default
            ];
        };
    });
  };
}
