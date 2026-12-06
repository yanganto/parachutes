{
  lib,
  writeShellScriptBin,
  cargo,
}:
writeShellScriptBin "publish-rust-crate" (lib.readFile ../../nix/scripts/publish-rust-crate.sh)
