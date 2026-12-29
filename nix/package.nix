{ fetchFromGitHub
, installShellFiles
, lib
, pkg-config
, pkgs
, rustPlatform
}:

rustPlatform.buildRustPackage rec {
  pname = "mulch";
  version = "0.1.0-5a87bd33";

  src = fetchFromGitHub {
    owner = "RogerNavelsaker";
    repo = "mulch";
    rev = "5a87bd33a99391c16510beeafdcb620bd6e7026f";
    hash = "sha256-iJ5Bfv9QI756VwC5uyPAT3cJ8dfftw6Z0+b7hshGYHI=";
  };

  cargoLock = {
    lockFile = "${src}/Cargo.lock";
    outputHashes = {
      "rhizome-0.1.0" = "sha256-kzYau2Y21LX2NAgb5oBKaPcPdyec9Zj6Htb6OpUW050=";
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
