{
  description = "CSES Problem Set OCaml Development Environment";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs =
    {
      self,
      nixpkgs,
      flake-utils,
    }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
      in
      {
        devShells.default = pkgs.mkShell {
          buildInputs = with pkgs; [
            ocamlPackages.ocaml
            ocamlPackages.dune_3
            ocamlPackages.findlib
            ocamlPackages.odoc
            ocamlPackages.ppx_inline_test
            ocamlPackages.ocamlformat
          ];

          shellHook = ''
            echo "CSES OCaml development environment"
            echo "Available commands:"
            echo "  dune build    - Build the project"
            echo "  dune exec cses - Run the main executable"
            echo "  dune utop     - Start OCaml REPL with project loaded"
          '';
        };
      }
    );
}
