{ lib
, rustPlatform
, fetchFromGitHub
, installShellFiles
, pkg-config
, zstd
}:
rustPlatform.buildRustPackage rec {
  pname = "canopy";
  version = "0.1.0-21021ad4";

  src = fetchFromGitHub {
    owner = "RogerNavelsaker";
    repo = "canopy";
    rev = "21021ad478d6189dcee40d2958e83a7f64624cc4";
    hash = "sha256-wMyNPvBBDy9oBOINy9U+cT+kyrfJkX3Hi+SNtskiJT4=";
  };

  cargoLock = {
    lockFile = ./../Cargo.lock;
    outputHashes = {
      "rhizome-0.1.0" = "sha256-iX8CoDtyl94+D9LRquoqvUvVm8HzI/0nXltDaSJVNyo=";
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
