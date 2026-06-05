#!/bin/bash
set -e
codium --uninstall-extension vladstudio.vscode-explorer-favorites || true
rm -f vscode-explorer-favorites-*.vsix
bun run compile
vsce package
codium --install-extension vscode-explorer-favorites-*.vsix
