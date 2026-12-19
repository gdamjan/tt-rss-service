{ pkgs }:

let
  tt-rss-plugin-readability = import ./tt-rss-readability.nix { pkgs=pkgs; };

in
  pkgs.stdenv.mkDerivation rec {
    pname = "tt-rss";
    version = "2026-12-18";
    rev = "22b127e602ed3ef29c479203c0c71bc04e0e7692";
    hash = "sha256-q2Bx/Yj8BsgvVuPkBqFSzBImPO4hG/fp+VwMV8iuw9k=";

    src = pkgs.fetchFromGitHub {
      owner = "tt-rss";
      repo = "tt-rss";
      inherit hash rev;
    };

    installPhase = ''
      mkdir -p $out/
      cp -a * $out/
      echo ${version}-${builtins.substring 0 8 rev} > $out/version_static.txt

      cp -a ${tt-rss-plugin-readability}/* $out/plugins/
    '';
  }
