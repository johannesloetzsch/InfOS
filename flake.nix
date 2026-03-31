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


    ## A stripped down version, that should be further refined
    nixosConfigurations."libretoy" = nixpkgs.legacyPackages.${InfOS.system}.nixos [
      disko.nixosModules.disko ./disko.nix
      ## TODO: a minimal configuration. Quickfix: excluding modules/defaults from modules used for full InfOS
      ./modules/bootloader
      ./modules/InfOS/config { inherit InfOS; }
      ./configuration.nix
      #./modules/libretoy/minimal.nix
    ];

    ## Can be installed using:
    ##   nix run .#info-install
    nixosConfigurations."${InfOS.hostName}" = nixpkgs.legacyPackages.${InfOS.system}.nixos [
      disko.nixosModules.disko ./disko.nix
      ./modules { inherit InfOS; }
      ./configuration.nix
    ];

    ## ISO without /home from stick
    ## To be evaluated by:
    ##   nix run nixpkgs#nixos-generators -- -f iso --flake .#infos_iso_home -o result.iso
    nixosConfigurations."${InfOS.hostName}_iso_home" = nixpkgs.legacyPackages.${InfOS.system}.nixos [
      disko.nixosModules.disko ./disko_home.nix
      ./modules { inherit InfOS; }
      ./configuration.nix
    ];

    ## ISO without mountpoints from stick
    ## To be evaluated by:
    ##   nix run nixpkgs#nixos-generators -- -f iso --flake .#infos_iso -o result.iso
    nixosConfigurations."${InfOS.hostName}_iso" = nixpkgs.legacyPackages.${InfOS.system}.nixos [
      ./modules { inherit InfOS; }
      ./configuration.nix
    ];


    packages.${InfOS.system} = { inherit (pkgs) disko; } //
    {
      "info-install" = import ./src/install { inherit pkgs; };
    };
  };
}
