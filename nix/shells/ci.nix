{
  lib,
  pkgs,
  ...
}:
let
  publish-rust-crate = pkgs.writeShellScriptBin "publish-rust-crate" (
    lib.readFile ../scripts/publish-rust-crate.sh
  );
in
pkgs.myMkShell {
  name = "ci";
  myScripts = [ publish-rust-crate ];
  nativeBuildInputs = with pkgs; [
    rustup
    cargo
  ];
}
