{ lib
, rustPlatform
, fetchFromGitHub
, installShellFiles
, pkg-config
, zstd
}:
rustPlatform.buildRustPackage rec {
  pname = "canopy";
  version = "0.1.0-a02b168d";

  src = fetchFromGitHub {
    owner = "RogerNavelsaker";
    repo = "canopy";
    rev = "a02b168d3d77ae7e2abaa981aa03ba2776f0b601";
    hash = "sha256-K2CsjWwAiYz6zYqdkV0E5tJLlszaT7SQpRzuP2TYLjE=";
  };

  cargoLock = {
    lockFile = ./../Cargo.lock;
    outputHashes = {
      "rhizome-0.1.0" = "sha256-wQHFdILVUoFQxdPEGmbENCddlq0CMZJ1tJAcMNv+zpQ=";
    };
  };

  nativeBuildInputs = [ installShellFiles pkg-config ];
  buildInputs = [ zstd ];

  postInstall = ''
    "$out/bin/canopy" completions bash > canopy.bash
    "$out/bin/canopy" completions zsh > _canopy
    "$out/bin/canopy" completions fish > canopy.fish
    installShellCompletion --cmd canopy \
      --bash canopy.bash \
      --zsh _canopy \
      --fish canopy.fish
  '';

  meta = {
    description = "Git-native prompt composition CLI";
    homepage = "https://github.com/RogerNavelsaker/canopy";
    license = lib.licenses.mit;
    mainProgram = "canopy";
    platforms = lib.platforms.linux ++ lib.platforms.darwin;
  };
}
