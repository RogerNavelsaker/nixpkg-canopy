{ lib
, rustPlatform
, fetchFromGitHub
, installShellFiles
, pkg-config
, zstd
, git
}:
rustPlatform.buildRustPackage rec {
  pname = "canopy";
  version = "0.1.0-782105e";

  src = fetchFromGitHub {
    owner = "RogerNavelsaker";
    repo = "canopy";
    rev = "782105e6ad9aa9748f5029dc3a8517582f6a2f8e";
    hash = "sha256-FU1pwK3xcKYpd9epfHDq0Oc7EsNa6g++5E9bwvZ5Lxo=";
  };

  cargoLock = {
    lockFile = ./../Cargo.lock;
    outputHashes = {
      "rhizome-0.1.0" = "sha256-Cv6e01hy2xXwmja+JpKKeTEuHseG6DnguTrIMGAKiyI=";
    };
  };

  nativeBuildInputs = [ installShellFiles pkg-config ];
  nativeCheckInputs = [ git ];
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
