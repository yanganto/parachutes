{
  writeShellScriptBin,
  cargo,
}:
writeShellScriptBin "publish-rust-crate" ''
  #!/usr/bin/env bash
  # Script to publish multiple Rust crates
  # Usage: ./crate-publish.sh <token> <crate1> [crate2 ...]

  TOKEN=$1
  shift

  if [ -z "$TOKEN" ]; then
    echo "Error: Token is required"
    exit 1
  fi

  # Login with the provided token
  ${cargo}/bin/cargo login "$TOKEN"

  # Process all remaining arguments as crates to publish
  CRATES=("$@")

  if [ \$#CRATES[@] -eq 0 ]; then
    echo "Error: No crates specified to publish"
    exit 1
  fi

  # Loop through all crates and publish them
  for crate in \$CRATES[@]; do
    echo "Publishing: $crate"
    ${cargo}/bin/cargo publish -p "$crate" || echo "Failed to publish $crate"
    echo "Sleeping 10 seconds before next crate..."
    sleep 10
  done

  echo "All crates published successfully!"
''
