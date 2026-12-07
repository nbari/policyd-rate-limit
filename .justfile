default: test
  @just --list

import '.justfiles/release.just'

export RELEASE_BUMP_FILES := "CHANGELOG.md"

_release-bump-metadata version:
  @bash .github/scripts/changelog.sh release {{quote(version)}}

# Test suite (check-only; the database tests need a Docker or Podman socket)
test: clippy fmt
  RUN_DOCKER_TESTS=1 cargo test --all-features

# Linting
clippy:
  cargo clippy --all-targets
  cargo clippy --all-targets --all-features

# Formatting check
fmt:
  cargo fmt --all -- --check

coverage:
  cargo llvm-cov --all-features --workspace

deb:
  cargo deb

# Get current version
version:
  @cargo metadata --no-deps --format-version 1 | jq -r '.packages[0].version'

# Release the tested develop commit and fast-forward main
release:
  @bash .github/scripts/release-develop.sh
