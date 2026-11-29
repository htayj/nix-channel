{ lib, stdenv, fetchFromGitHub, pkg-config, ncurses }:

stdenv.mkDerivation {
  pname = "pdp10-supdup";
  # Upstream has no releases.
  version = "0-unstable-2026-08-19";

  src = fetchFromGitHub {
    owner = "PDP-10";
    repo = "supdup";
    rev = "9e07a828f01599caadc089d7db799e9738acf1fe";
    hash = "sha256-PiFe8p3epL2/mf5XBbwqoNGYTpxfB65/xSS2cYmU8s4=";
  };

  nativeBuildInputs = [ pkg-config ];
  buildInputs = [ ncurses ];

  # The default target builds only the client; supdupd is unfinished.
  makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];
  enableParallelBuilding = true;

  installPhase = ''
    runHook preInstall
    install -Dm755 supdup $out/bin/supdup
    install -Dm644 -t $out/share/doc/pdp10-supdup COPYING README.md INFO
    runHook postInstall
  '';

  meta = {
    description = "SUPDUP protocol client for ITS and other PDP-10 hosts over TCP or Chaosnet";
    homepage = "https://github.com/PDP-10/supdup";
    # COPYING is a 2001 e-mail in which the author permits redistribution but
    # grants no explicit licence; the code also derives from 4.2BSD telnet.
    license = lib.licenses.unfreeRedistributable;
    platforms = [ "x86_64-linux" ];
    mainProgram = "supdup";
  };
}
