{
  description = "A very basic flake";

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixpkgs-unstable/nixexprs.tar.zst";
  };

  outputs = inputs: {
    packages = builtins.mapAttrs (system: pkgs: {
      default = pkgs.callPackage ./package.nix {};
    }) inputs.nixpkgs.legacyPackages;
    overlays.default = (final: prev: {
      tangerine-nvim = final.callPackage ./package.nix {};
    });
  };
}
