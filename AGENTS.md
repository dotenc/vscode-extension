# Repository Guidelines

This repository builds the dotenc VS Code extension for the Visual Studio Marketplace and Open VSX. The extension uses the installed CLI from [dotenc/dotenc](https://github.com/dotenc/dotenc).

- Use Bun for dependency installs and checks. Run `bun install --frozen-lockfile`, `bun audit`, `bun run typecheck`, `bun run test`, and `bun run package` before proposing release changes.
- Run `bun run test:integration` when changing editor integration. Use `bun run dev` for manual checks with the installed CLI, or set `DOTENC_CLI_PATH` to a candidate executable and `DOTENC_DEV_WORKSPACE` to a disposable test workspace.
- Preserve Workspace Trust, machine-scoped CLI settings, and compatibility with the minimum CLI version in `src/helpers/minDotencVersion.js`. Check README.md and SECURITY.md when those behaviors change.
- Use synthetic data for test fixtures. Keep private keys, plaintext credentials, and the encrypted publishing environment out of the VSIX.
- Keep the extension identifier `dotenc.dotenc-vscode-extension` on both registries. Follow [the publishing runbook](docs/release.md) for signing off on the migration and publishing.
