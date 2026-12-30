{ fetchFromGitHub
, installShellFiles
, lib
, pkg-config
, pkgs
, rustPlatform
}:

rustPlatform.buildRustPackage rec {
  pname = "mulch";
  version = "0.1.0-2cc1c186";

  src = fetchFromGitHub {
    owner = "RogerNavelsaker";
    repo = "mulch";
    rev = "2cc1c18631f5fada9e0cc93951a19b4af471a7d2";
    hash = "sha256-Tx1iRh/k8lPuRc7FedjubfYUgeB7oUVBySv+MDOTm0U=";
  };

  cargoLock = {
    lockFile = "${src}/Cargo.lock";
    outputHashes = {
      "rhizome-0.1.0" = "sha256-Cv6e01hy2xXwmja+JpKKeTEuHseG6DnguTrIMGAKiyI=";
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
