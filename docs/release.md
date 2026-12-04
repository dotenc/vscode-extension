# Publishing the extension

Both registries use `dotenc.dotenc-vscode-extension`. Use the existing `dotenc` publisher and namespace. Keep the next extension version ahead of the versions already published.

## Trusted Publishing

Register the workflow in both registries after it is on `main`. The GitHub Actions environment restricts publishing to `main`. The workflow obtains short-lived credentials at publish time.

| Field | Value |
| --- | --- |
| GitHub owner | `dotenc` |
| Repository | `vscode-extension` |
| Workflow filename | `extension.yml` |
| GitHub environment | `dotenc-extension-publishing` |

- In [Visual Studio Marketplace](https://marketplace.visualstudio.com/manage), open the `dotenc` publisher and create a **Trusted Publishing** policy named `dotenc-extension-publishing`. [Marketplace setup instructions](https://code.visualstudio.com/api/working-with-extensions/publishing-extension#publish-with-github-actions-and-trusted-publishing)
- In [Open VSX Trusted Publishers](https://open-vsx.org/user-settings/trusted-publishers), add a GitHub trusted publisher for extension `dotenc-vscode-extension` in namespace `dotenc`. [Open VSX setup instructions](https://github.com/eclipse-openvsx/openvsx/wiki/Trusted-Publishing#register-a-trusted-publisher)

## Cutover

1. Merge the documentation changes in [dotenc/dotenc](https://github.com/dotenc/dotenc). Give `/integrations/vscode/` a source file in that repo, so its docs build never depends on a second checkout.
2. Verify that the VSIX installs in VS Code and that the extension works with its minimum supported and current CLI releases. For CLI changes affecting extension commands or JSON output, also check the candidate executable with `DOTENC_CLI_PATH`.
3. Remove the monorepo's publishing workflow and extension-specific build, audit, and coverage jobs after standalone CI is running. Keep the extension audit in the security review and verify the CLI installer uses the published extension ID.
4. Once the old publishing workflow is off and both Trusted Publishing registrations are in place, set the `MARKETPLACE_PUBLISH_ENABLED` repository variable to `true`.
5. Bump `package.json` on `main`, then manually dispatch the **Extension CI and release** workflow from `main`. Select the pre-release input for a pre-release. Verify the new version on both listings after the workflow completes.
6. Remove the superseded `marketplace` environment from the standalone repository after the first successful release.

The workflow gives both publishers the VSIX built and checked by its validation job. A rerun can recover a partial publish because it skips versions a registry already accepted.
