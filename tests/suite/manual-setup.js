const vscode = require("vscode")

exports.run = async () => {
	const executablePath = process.env.DOTENC_CLI_PATH || "dotenc"
	await vscode.workspace
		.getConfiguration("dotenc")
		.update("executablePath", executablePath, vscode.ConfigurationTarget.Global)

	// Keep VS Code open until the user closes it.
	return new Promise(() => {})
}
