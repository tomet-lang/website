{
  description = "Tomet documentation site (Astro, rendered by the tomet CLI)";

  nixConfig = {
    extra-substituters = [ "https://tomet.cachix.org" ];
    extra-trusted-public-keys = [ "tomet.cachix.org-1:9c/iO8Tb6YOM+3r55t12W3fOJK+66itPEaIe8Rs9MDw=" ];
  };

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-parts.url = "github:hercules-ci/flake-parts";
    treefmt-nix = {
      url = "github:numtide/treefmt-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # --- Tool ---
    # The one tomet revision this site is about: its CLI (through sisho) and its
    # documents come from here.
    tomet = {
      url = "github:tomet-lang/tomet";
      inputs.twrit.follows = "";
      inputs.tomet-shelf.follows = "";
      inputs.catasto.follows = "";
      inputs.sisho.follows = "";
    };
    sisho = {
      url = "github:tomet-lang/sisho";
      inputs.tomet.follows = "tomet";
    };
    # The renderer: @tomet/astro and @tomet/wasm.
    bindings = {
      url = "github:tomet-lang/bindings";
      inputs.tomet-convert.follows = "";
      inputs.tomet.follows = "";
      inputs.twrit.follows = "";
      inputs.catasto.follows = "";
      inputs.sisho.follows = "";
    };
  };

  outputs = inputs: import ./nix inputs;
}
