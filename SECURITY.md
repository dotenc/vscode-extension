# Security

Report vulnerabilities privately through [dotenc GitHub Security Advisories](https://github.com/dotenc/dotenc/security/advisories/new).

The extension requires a trusted workspace to run the local dotenc executable. Executable path and automatic decrypted-view settings are machine-scoped. Decrypted files are shown in editor memory and unsaved edits may be persisted by VS Code's backup features. The [dotenc security model](https://github.com/dotenc/dotenc/blob/main/SECURITY.md#vs-code-extension-trust-model) describes the details.

The release job requests short-lived credentials from the Visual Studio Marketplace and Open VSX using GitHub Actions OIDC. The registry policies bind publishing to the release workflow and its GitHub environment, which allows deployments from `main` only. See the [release runbook](https://github.com/dotenc/vscode-extension/blob/main/docs/release.md) for the policy settings.
