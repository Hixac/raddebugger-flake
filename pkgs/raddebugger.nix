{
  release ? false,

  lib,
  llvm,
  stdenv,
  fetchFromGitHub,
  libX11,
  libXext,
  libXfixes,
  libXrandr,
  freetype,
  libGL,
  libglvnd,
  ...
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "raddebugger";
  version = "0.9.29-alpha";

  src = fetchFromGitHub {
    owner = "EpicGames";
    repo = "raddebugger";
    tag = "v${finalAttrs.version}";
    sha256 = "sha256-IQNicRWKdIamDeQU1RRceRR2QgoUlomQYoeCgepO10w=";
  };

  buildInputs = [
    freetype
    libX11
    libXext
    libXfixes
    libXrandr
    libGL
    libglvnd
    llvm
  ];

  postPatch = ''
    substituteInPlace build.sh \
      --replace-fail 'git describe --always --dirty' 'echo ${finalAttrs.version}' \
      --replace-fail 'git rev-parse HEAD' 'echo ${finalAttrs.src.rev or "unknown"}'

    # x11: don't die on BadMatch from XSetInputFocus when the WM has the window
    # unmapped (invisible tag / iconified / MapRequest still pending)
    patch -p1 < ${./raddbg-x11-focus.patch}

    # dwarf: bind forward-declared (DW_AT_declaration) UDTs to their complete
    # definitions, so variables typed by the declaration don't render as `{}`
    patch -p1 < ${./raddbg-dwarf-incomplete-types.patch}
  '';

  buildPhase = ''
    runHook preBuild
    bash ./build.sh gcc raddbg ${lib.optionalString release "release"}
    runHook postBuild
  '';

  installPhase = ''
    runHook preInstall
    install -Dm755 build/raddbg $out/bin/raddbg
    runHook postInstall
  '';

  meta = {
    description = "Debugger for Windows, Linux and macOS";
    homepage = "https://github.com/EpicGames/raddebugger";
    license = lib.licenses.mit;
    mainProgram = "raddbg";
    platforms = [ "x86_64-linux" ];
  };
})
