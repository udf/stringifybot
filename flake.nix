{
  description = "StringifyBot development environment";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
  };

  outputs =
    inputs:
    let
      inherit (inputs.nixpkgs) lib;
      nixpkgs = inputs.nixpkgs;
      forSystems =
        systems: function: lib.genAttrs systems (system: function nixpkgs.legacyPackages.${system});
    in
    {
      devShells = forSystems [ "x86_64-linux" ] (
        pkgs:
        let
          pythonPkg = pkgs.python3.withPackages (ps: [
            (pkgs.python3Packages.callPackage ./packages/bprint.nix { })
            ps.telethon
          ]);
        in
        {
          default = pkgs.mkShell {
            shellHook = ''
              export NIX_PYTHON_PATH="${lib.getExe pythonPkg}"
            '';

            packages = [ pythonPkg ];
          };
        }
      );

      lib = {
        bprint = ./packages/bprint.nix;
      };
    };
}
