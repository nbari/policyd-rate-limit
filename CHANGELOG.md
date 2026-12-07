Changelog
=========

## [1.2.1] - 2026-12-07

- Publish GitHub release notes from the matching entry in this changelog.

## 1.2.0
- telemetry (OpenTelemetry) is now optional, build with `--features telemetry`
- `--version` shows the commit and date
- release static Linux binaries, .rpm and .deb packages (x86_64 and aarch64)
- update dependencies (sqlx 0.9, OpenTelemetry 0.33)
- add security policy

## 1.1.0
- support multiple rate windows and add integration tests for postgres/mariadb/sqlite

## 1.0.1
- improve reset_quota_if_expired by obtaining now and avoiding to call function twice

## 1.0.0
- using sqlx to support multiple database backends
- using tokio to support async
- simplify the arguments to the command line by using limit and rate directly
