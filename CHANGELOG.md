Changelog
=========

## 1.2.0
- OpenTelemetry trace export is now the optional `telemetry` Cargo feature, off by
  default: release binaries, `.deb` packages and `cargo install policyd-rate-limit`
  no longer include it. Build with `--features telemetry` to keep OTLP export
- `--version` shows the short commit and its date, as `1.2.0 (<commit> <YYYY-MM-DD>)`;
  `-V` prints the version alone
- releases ship static Linux binaries (x86_64 and aarch64) as `.tar.gz` and `.deb`,
  with `SHA256SUMS` and build provenance attestations
- update dependencies: sqlx 0.9, OpenTelemetry 0.33, tracing-opentelemetry 0.34, tokio 1.54
- add a security policy (`.github/SECURITY.md`)

## 1.1.0
- support multiple rate windows and add integration tests for postgres/mariadb/sqlite

## 1.0.1
- improve reset_quota_if_expired by obtaining now and avoiding to call function twice

## 1.0.0
- using sqlx to support multiple database backends
- using tokio to support async
- simplify the arguments to the command line by using limit and rate directly
