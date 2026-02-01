{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-25.11";
    disko = {
      url = "github:nix-community/disko/latest";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, disko }:
  let
    InfOS = builtins.fromJSON (builtins.readFile ./InfOS.json);
    pkgs = import nixpkgs { inherit (InfOS) system; } //
           { inherit (disko.packages.${InfOS.system}) disko; };
  in
  {
    nixosModules = import ./modules/all.nix;

    nixosConfigurations."libretoy" = nixpkgs.legacyPackages.${InfOS.system}.nixos [
      disko.nixosModules.disko ./disko.nix
      ## TODO: a minimal configuration. Quickfix: excluding modules/defaults from modules used for full InfOS
      ./modules/bootloader
      ./modules/InfOS/config { inherit InfOS; }
      ./configuration.nix
    ];

    nixosConfigurations."${InfOS.hostName}" = nixpkgs.legacyPackages.${InfOS.system}.nixos [
      disko.nixosModules.disko ./disko.nix
      ./modules
      { inherit InfOS; }
      ./configuration.nix
    ];

    packages.${InfOS.system} = { inherit (pkgs) disko; } //
    {
      "info-install" = import ./src/install { inherit pkgs; };
    };
  };
}
