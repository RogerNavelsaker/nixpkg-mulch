{ fetchFromGitHub
, installShellFiles
, lib
, pkg-config
, pkgs
, rustPlatform
}:

rustPlatform.buildRustPackage rec {
  pname = "mulch";
  version = "0.1.0-47fffe96";

  src = fetchFromGitHub {
    owner = "RogerNavelsaker";
    repo = "mulch";
    rev = "47fffe963a8058d87b0a1b5db6bfc7bd55998f5e";
    hash = "sha256-ftK/IawlChbSuC6vsrPNALasQ1BJOWMq1ZeuEfLuicY=";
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
