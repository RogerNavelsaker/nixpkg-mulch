{ fetchFromGitHub
, installShellFiles
, lib
, pkg-config
, pkgs
, rustPlatform
}:

rustPlatform.buildRustPackage rec {
  pname = "mulch";
  version = "0.1.0-d77cc2af";

  src = fetchFromGitHub {
    owner = "RogerNavelsaker";
    repo = "mulch";
    rev = "d77cc2af14d3b353bd567420d3c9ec7036d92ec5";
    hash = "sha256-+0zI3xEs46lMTegH0ILzGzmyDMZK2MROrIi5Wq2DsNM=";
  };

  cargoLock = {
    lockFile = "${src}/Cargo.lock";
    outputHashes = {
      "rhizome-0.1.0" = "sha256-wQHFdILVUoFQxdPEGmbENCddlq0CMZJ1tJAcMNv+zpQ=";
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
