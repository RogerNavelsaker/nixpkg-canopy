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
  version = "0.1.0-00a9a995";

  src = fetchFromGitHub {
    owner = "RogerNavelsaker";
    repo = "canopy";
    rev = "00a9a99541c2c93e45c77dc5568a01ac4101e26d";
    hash = "sha256-geGSZR7udrHVMdSjsTjAoMb0RB3fMKG7y2Ospn2STHc=";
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
