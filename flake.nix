{
  description = "";
  inputs.nixpkgs.url = "https://nixos.org/channels/nixpkgs-unstable/nixexprs.tar.xz";
  inputs.mkdev = {
    type = "github";
    owner = "4jamesccraven";
    repo = "mkdev";
    ref = "next";
    inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs =
    { nixpkgs, mkdev, ... }:
    let
      inherit (nixpkgs) lib;
      eachDefaultSystem =
        function:
        lib.genAttrs
          [
            "x86_64-linux"
            "aarch64-linux"
            "x86_64-darwin"
            "aarch64-darwin"
          ]
          (
            system:
            function (
              import nixpkgs {
                inherit system;
                overlays = [ mkdev.overlays.default ];
              }
            )
          );
    in
    {

      devShells = eachDefaultSystem (pkgs: {
        default = pkgs.mkShell {
          buildInputs = builtins.attrValues {
            inherit (pkgs)
              vhs
              charm-freeze
              mkdev
              ;
          };
        };
      });

    };
}
