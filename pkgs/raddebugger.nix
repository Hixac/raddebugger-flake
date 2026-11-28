{ stdenv, fetchFromGitHub, ... }:

stdenv.mkDerivation (finalAttrs: {
  pname = "raddebugger";
  version = "v0.9.29-alpha";
  src = fetchFromGitHub {
    owner = "EpicGames";
    repo = "raddebugger";
    tag = "v${finalAttrs.version}";
    hash = "sha256-qhavPigPvDNr2tt/x/XYGWRR7aFdZWRtGK2LKzAkgqE=";
  };
})
