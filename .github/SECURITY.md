# Security Policy

## Supported Versions

Security updates are provided for the latest published `policyd-rate-limit`
release line. Users should upgrade to the newest patch release before
reporting a problem.

| Version | Supported |
| ------- | --------- |
| 1.1.x   | ✅        |
| < 1.1   | ❌        |

## Reporting a Vulnerability

Please do not open a public GitHub issue or discussion for a suspected
security vulnerability.

Report vulnerabilities privately by emailing
[nbari@tequila.io](mailto:nbari@tequila.io). Include, when possible:

- A description of the vulnerability and its potential impact
- The affected `policyd-rate-limit` version, platform, and database backend
  (PostgreSQL, MariaDB/MySQL, or SQLite)
- Steps to reproduce the issue or a minimal proof of concept
- Whether the issue involves parsing Postfix policy requests, the Unix socket
  and its permissions, rate-limit accounting (for example a way to bypass or
  exhaust another user's quota), SQL queries, handling of the database DSN and
  its credentials, the Debian package and systemd unit, or OpenTelemetry export
- Any suggested mitigation or fix

You can expect an initial response within 48 hours and a status update within
seven days. If the report is accepted, the maintainer will coordinate a fix
and release timeline based on its severity and complexity. If it is declined,
the response will explain why it is not considered a vulnerability.

Please keep the report confidential until a fixed release is available or a
disclosure timeline has been agreed upon.

## Scope

Reports about vulnerabilities in `policyd-rate-limit` itself or in the way it
uses its dependencies are in scope. General support questions,
misconfigurations of Postfix or the database server, and vulnerabilities that
only affect an upstream dependency should be reported to the relevant upstream
project unless `policyd-rate-limit` uses the dependency in an exploitable way.

## Verifying releases

Release files are listed in `SHA256SUMS` and carry GitHub build provenance
attestations. See [RELEASING.md](../RELEASING.md#verify-a-download) for the
commands that verify a download.
