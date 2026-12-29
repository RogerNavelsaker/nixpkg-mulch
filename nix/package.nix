{ fetchFromGitHub
, installShellFiles
, lib
, pkg-config
, pkgs
, rustPlatform
}:

rustPlatform.buildRustPackage rec {
  pname = "mulch";
  version = "0.1.0-0b0365b0";

  src = fetchFromGitHub {
    owner = "RogerNavelsaker";
    repo = "mulch";
    rev = "0b0365b06d14f79227e90482a41f15b3f8caef3e";
    hash = "sha256-XSCykeQ/kehc8wVTbmRxjyrCJot3BwxMzPB8E0Jz79E=";
  };

  cargoLock = {
    lockFile = "${src}/Cargo.lock";
    outputHashes = {
      "rhizome-0.1.0" = "sha256-JAcQPrMbQnxtHdPHMZTfaAinzIy+HXbPMYAPPqvLBhg=";
    };
  };

  nativeBuildInputs = [ installShellFiles pkg-config ];
  nativeCheckInputs = [ pkgs.git ];
  buildInputs = [ pkgs.zstd ];

  postInstall = ''
    "$out/bin/mulch" completions bash > mulch.bash
    "$out/bin/mulch" completions zsh > _mulch
    "$out/bin/mulch" completions fish > mulch.fish
    installShellCompletion --cmd mulch \
      --bash mulch.bash \
      --zsh _mulch \
      --fish mulch.fish
  '';

  meta = with lib; {
    description = "Git-native structured expertise store with Turso index over JSONL";
    homepage = "https://github.com/RogerNavelsaker/mulch";
    license = licenses.mit;
    mainProgram = "mulch";
    platforms = platforms.linux ++ platforms.darwin;
  };
}
