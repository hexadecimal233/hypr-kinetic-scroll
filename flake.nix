{
  description = "Kinetic (inertial) scrolling plugin for Hyprland touchpads";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
  };

  outputs = { self, nixpkgs }: let
    systems = [ "x86_64-linux" "aarch64-linux" ];
    forAllSystems = nixpkgs.lib.genAttrs systems;
  in {
    packages = forAllSystems (system: let
      pkgs = nixpkgs.legacyPackages.${system};
    in {
      default = pkgs.hyprlandPlugins.mkHyprlandPlugin {
        pluginName = "hypr-kinetic-scroll";
        version = "0.1.0";
        src = ./.;
        installPhase = ''
          mkdir -p $out/lib
          cp hypr-kinetic-scroll.so $out/lib/libhypr-kinetic-scroll.so
        '';
        meta = {
          description = "Kinetic (inertial) scrolling plugin for Hyprland touchpads";
          homepage = "https://github.com/savonovv/hypr-kinetic-scroll";
          license = nixpkgs.lib.licenses.mit;
          platforms = nixpkgs.lib.platforms.linux;
          maintainers = [ ];
        };
      };
    });

    devShells = forAllSystems (system: let
      pkgs = nixpkgs.legacyPackages.${system};
    in {
      default = pkgs.mkShell {
        buildInputs = [ pkgs.hyprland pkgs.pkg-config ];
      };
    });
  };
}
