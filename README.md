# t128n/dns

DNS configuration managed with DNSControl.

## Usage

`bun run validate`: Full configuration validation.
`bun run check`: DNSControl-focused validation.
`bun run preview`: Preview changes without applying them.
`bun run push`: Apply changes to DNS providers.

## CI

- **Validate** runs `bun run validate` on every pull request, without credentials.
- **Deploy DNS** validates, previews and pushes on every merge to `main`. It stops before pushing if the preview would delete live records. To allow that, run it manually and tick "Allow this run to delete live records".
- **Weekly DNS Drift Check** compares the live zone with the config and keeps one "DNS Drift Detected" issue up to date. To run it manually, go to Actions → Weekly DNS Drift Check → Run workflow. It never changes the zone.

## Getting Started

1. Clone repository
2. Run `mise install` to install dev-dependencies.
3. Run `bun install` to install dependencies.
4. Setup credentials by copying `.env.example` to `.env.local` and filling in the required values.

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.
