{
  description = "StringifyBot Telegram bot";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";
    bepis-bot.url = "github:udf/bepis_bot";
  };

  outputs =
    {
      self,
      nixpkgs,
      bepis-bot,
    }:
    let
      inherit (nixpkgs) lib;
      systems = [
        "x86_64-linux"
        "aarch64-linux"
      ];
      forAllSystems = nixpkgs.lib.genAttrs systems;
    in
    {
      packages = forAllSystems (
        system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
          python = pkgs.python3;
          beautyPrint = python.pkgs.callPackage ./packages/bprint.nix { };
          bepisBot = python.pkgs.callPackage bepis-bot.lib.bepisBot { };
        in
        {
          default = python.pkgs.callPackage ./packages/stringifybot.nix {
            inherit beautyPrint bepisBot;
          };
        }
      );

      apps = forAllSystems (
        system:
        let
          package = self.packages.${system}.default;
        in
        {
          default = {
            type = "app";
            program = "${package}/bin/stringifybot";
          };
        }
      );

      devShells = forAllSystems (
        system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
          pythonPkg = (
            pkgs.python3.withPackages (ps: [
              ps.telethon
              (pkgs.python3.pkgs.callPackage ./packages/bprint.nix { })
              (pkgs.python3.pkgs.callPackage bepis-bot.lib.bepisBot { })
            ])
          );
        in
        {
          default = pkgs.mkShell {
            packages = [
              pythonPkg
            ];
            shellHook = ''
              export NIX_PYTHON_PATH="${lib.getExe pythonPkg}"
            '';
          };
        }
      );

      lib = {
        bprint = ./packages/bprint.nix;
        bepisBot = bepis-bot.lib.bepisBot;
      };
    };
}
