{
  lib,
  stdenv,
  fetchFromGitHub,
  rustPlatform,
  apple-sdk,
}:
rustPlatform.buildRustPackage rec {
  pname = "rift-wm";
  version = "0.9.1";

  src = fetchFromGitHub {
    owner = "acsandmann";
    repo = "rift";
    rev = "v${version}";
    hash = "sha256-4r1WSsI16u58+9XHuS/JkMiaUIsK4DQb9c0WVzqk9So=";
  };

  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
    apple-sdk
  ];

  cargoHash = "sha256-vf4cyhM9WmXlXr8smqj2NQTL0MF0+X2gGbaPWVhaEv4=";

  checkFlags = [
    "--skip=actor::reactor::tests::empty_active_space_membership_during_wake_race_does_not_blank_known_active_windows"
  ];

  meta = {
    description = "Tiling window manager for macOS";
    homepage = "https://github.com/acsandmann/rift";
    changelog = "https://github.com/acsandmann/rift/releases/tag/v${version}";
    license = lib.licenses.asl20;
    mainProgram = "rift";
    platforms = lib.platforms.darwin;
  };
}
