{ lib
, rustPlatform
, fetchFromGitHub
, installShellFiles
, pkg-config
, zstd
}:
rustPlatform.buildRustPackage rec {
  pname = "canopy";
  version = "0.1.0-a76cdc34";

  src = fetchFromGitHub {
    owner = "RogerNavelsaker";
    repo = "canopy";
    rev = "a76cdc34fa0aaf3bf3f7437e63858b2b5df22fb4";
    hash = "sha256-ZAEewDHdTYyXwYoVvTg7QUUc2vNfTbN109zILfEYVUs=";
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
