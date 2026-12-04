# Publishing the extension

Both registries use `dotenc.dotenc-vscode-extension`. Use the existing `dotenc` publisher and namespace. Keep the next extension version ahead of the versions already published.

## Trusted Publishing

Register the workflow in both registries before dispatching it. The GitHub Actions environment restricts publishing to `main`. The workflow obtains short-lived credentials at publish time.

| Field | Value |
| --- | --- |
| GitHub owner | `dotenc` |
| Repository | `vscode-extension` |
| Workflow filename | `extension.yml` |
| GitHub environment | `dotenc-extension-publishing` |

- In [Visual Studio Marketplace](https://marketplace.visualstudio.com/manage), open the `dotenc` publisher and create a **Trusted Publishing** policy named `dotenc-extension-publishing`. [Marketplace setup instructions](https://code.visualstudio.com/api/working-with-extensions/publishing-extension#publish-with-github-actions-and-trusted-publishing)
- In [Open VSX Trusted Publishers](https://open-vsx.org/user-settings/trusted-publishers), add a GitHub trusted publisher for extension `dotenc-vscode-extension` in namespace `dotenc`. [Open VSX setup instructions](https://github.com/eclipse-openvsx/openvsx/wiki/Trusted-Publishing#register-a-trusted-publisher)

## Cutover

1. Choose a version in `package.json` that neither registry has published. Use a pre-release for the first standalone publish and keep the old workflow's version unchanged.
2. Set the `MARKETPLACE_PUBLISH_ENABLED` repository variable to `true`, then manually dispatch **Extension CI and release** from `main` with the pre-release option. Verify that both listings report the version as a pre-release and that its VSIX installs. Clear the variable after the test while the monorepo workflow is still present.
3. Publish a new stable version from the standalone repository with the pre-release option off. Verify that both registries serve it as stable and point to the standalone repository.
4. Remove the monorepo's extension publishing workflow and extension-specific build, audit, and coverage jobs. Keep the extension guide for `/integrations/vscode/` in the monorepo and audit the standalone repo separately.
5. After the cleanup lands, remove the monorepo's unused `VSCE_PAT` and `OVSX_PAT` Actions secrets and the superseded `marketplace` environment in the standalone repo.

For CLI changes affecting extension commands or JSON output, verify the extension with the candidate executable using `DOTENC_CLI_PATH` as well as the minimum supported and current CLI releases.

The workflow gives both publishers the VSIX built and checked by its validation job. A rerun can recover a partial publish because it skips versions a registry already accepted.
