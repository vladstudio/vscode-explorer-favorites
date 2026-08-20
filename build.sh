#!/bin/bash
set -e
code --uninstall-extension vladstudio.vscode-explorer-favorites || true
rm -f vscode-explorer-favorites-*.vsix
bun run compile
vsce package
code --install-extension vscode-explorer-favorites-*.vsix
