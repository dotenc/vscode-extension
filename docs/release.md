# Publishing the extension

Both registries use `dotenc.dotenc-vscode-extension`. Use the existing `dotenc` publisher and namespace. Keep the next extension version ahead of the versions already published.

## Credentials

- The GitHub Actions environment `marketplace` accepts deployments from the `main` branch. Its `DOTENC_PRIVATE_KEY_BASE64` secret holds this repo's dedicated dotenc CI identity.
- A maintainer with access runs `dotenc env edit marketplace` from the repository root to set `VSCE_PAT` (Visual Studio Marketplace publishing access) and `OVSX_PAT` (Open VSX publishing access). Commit only the encrypted environment and open a PR. The values stay in dotenc.
- The workflow decrypts the environment only in the publishing step. It masks both tokens before running the publishers and supplies each registry only its own token.

## Cutover

1. Merge the documentation changes in [dotenc/dotenc](https://github.com/dotenc/dotenc). Give `/integrations/vscode/` a source file in that repo, so its docs build never depends on a second checkout.
2. Verify that the VSIX installs in VS Code and that the extension works with its minimum supported and current CLI releases. For CLI changes affecting extension commands or JSON output, also check the candidate executable with `DOTENC_CLI_PATH`.
3. Remove the monorepo's publishing workflow and extension-specific build, audit, and coverage jobs after standalone CI is running. Keep the extension audit in the security review and verify the CLI installer uses the published extension ID.
4. Once the old publisher is off and both tokens are set, set the `MARKETPLACE_PUBLISH_ENABLED` repository variable to `true`.
5. Bump `package.json` on `main`, then manually dispatch the **Extension CI and release** workflow from `main`. Select the pre-release input for a pre-release. Verify the new version on both listings after the workflow completes.

The workflow gives both publishers the VSIX built and checked by its validation job. A rerun can recover a partial publish because it skips versions a registry already accepted.
