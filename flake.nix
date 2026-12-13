{
  description = "NixOS configurations for momiji, keyaki, icho, fuchsia and pawass";

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixos-26.11/nixexprs.tar.zst";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    nix-flatpak.url = "github:gmodena/nix-flatpak/v0.8.0";
    bootvine = {
      url = "git+https://codeberg.org/wvhulle/bootvine";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    home-manager-unstable = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs-unstable";
    };

    agenix = {
      url = "github:ryantm/agenix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    lanzaboote = {
      url = "github:nix-community/lanzaboote/v1.2.0";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    arion = {
      url = "github:hercules-ci/arion";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    mpc-bot = {
      url = "git+ssh://git@github.com/TVRZdev/MPC-bot.git?ref=mpc-bot-golang";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    freesm = {
      url = "github:freesmteam/freesmlauncher";
      inputs.nixpkgs.follows = "nixpkgs-unstable";
    };
    nixcord = {
      url = "github:4evy/nixcord";
      inputs.nixpkgs-packages.follows = "nixpkgs-unstable";
    };
    spicetify = {
      url = "github:Gerg-L/spicetify-nix";
      inputs.nixpkgs.follows = "nixpkgs-unstable";
    };
    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs = {
        home-manager.follows = "home-manager-unstable";
        nixpkgs.follows = "nixpkgs-unstable";
      };
    };

    calagopus = {
      url = "github:wanivy/nix-calagopus";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = inputs @ {
    nixpkgs,
    nixpkgs-unstable,
    ...
  }: let
    hostSystems = {
      momiji = "x86_64-linux";
      keyaki = "x86_64-linux";
      icho = "x86_64-linux";
      fuchsia = "x86_64-linux";
      pawass = "x86_64-linux";
    };
    supportedSystems = nixpkgs.lib.unique (builtins.attrValues hostSystems);
    forAllSystems = nixpkgs.lib.genAttrs supportedSystems;

    unstableOverlay = final: _prev: {
      unstable = import nixpkgs-unstable {
        system = final.stdenv.hostPlatform.system;
        config.allowUnfree = true;
      };
    };
    localPackagesOverlay = final: _prev: {
      localPackages = import ./packages {pkgs = final;};
    };

    commonModules = [
      inputs.disko.nixosModules.disko
      ./modules/common.nix
      {nixpkgs.overlays = [unstableOverlay localPackagesOverlay];}
    ];

    mkNixosSystem = {
      modules,
      nixpkgsSource ? nixpkgs,
      specialArgs ? {},
      system,
    }:
      nixpkgsSource.lib.nixosSystem {
        inherit specialArgs system;
        modules = commonModules ++ modules;
      };
  in {
    nixosConfigurations = {
      momiji = mkNixosSystem {
        nixpkgsSource = nixpkgs-unstable;
        system = hostSystems.momiji;
        specialArgs = {
          inputs = inputs // {nixpkgs = nixpkgs-unstable;};
        };
        modules = [
          inputs.home-manager-unstable.nixosModules.home-manager
          inputs.nix-flatpak.nixosModules.nix-flatpak
          inputs.bootvine.nixosModules.default
          inputs.lanzaboote.nixosModules.lanzaboote
          ./hosts/momiji
          {
            home-manager = {
              sharedModules = [
                inputs.zen-browser.homeModules.beta
                inputs.spicetify.homeManagerModules.spicetify
                inputs.nixcord.homeModules.nixcord
              ];
              extraSpecialArgs = {
                inherit (inputs) agenix freesm spicetify;
              };
            };
          }
        ];
      };

      keyaki = mkNixosSystem {
        nixpkgsSource = nixpkgs-unstable;
        system = hostSystems.keyaki;
        specialArgs = {
          inputs = inputs // {nixpkgs = nixpkgs-unstable;};
        };
        modules = [
          inputs.home-manager-unstable.nixosModules.home-manager
          inputs.nix-flatpak.nixosModules.nix-flatpak
          inputs.bootvine.nixosModules.default
          ./hosts/keyaki
          {
            home-manager = {
              sharedModules = [
                inputs.zen-browser.homeModules.beta
                inputs.spicetify.homeManagerModules.spicetify
                inputs.nixcord.homeModules.nixcord
              ];
              extraSpecialArgs = {
                inherit (inputs) freesm spicetify;
              };
            };
          }
        ];
      };

      icho = mkNixosSystem {
        nixpkgsSource = nixpkgs;
        system = hostSystems.icho;
        specialArgs = {inherit inputs;};
        modules = [
          inputs.agenix.nixosModules.default
          inputs.mpc-bot.nixosModules.default
          ./hosts/icho
        ];
      };

      fuchsia = mkNixosSystem {
        system = hostSystems.fuchsia;
        specialArgs = {inherit inputs;};
        modules = [
          inputs.agenix.nixosModules.default
          inputs.calagopus.nixosModules.default
          {nixpkgs.overlays = [inputs.calagopus.overlays.default];}
          ./hosts/fuchsia
        ];
      };

      pawass = mkNixosSystem {
        system = hostSystems.pawass;
        specialArgs = {inherit inputs;};
        modules = [
          inputs.agenix.nixosModules.default
          inputs.arion.nixosModules.arion
          ./hosts/pawass
        ];
      };
    };

    formatter = forAllSystems (system: nixpkgs.legacyPackages.${system}.alejandra);
  };
}
