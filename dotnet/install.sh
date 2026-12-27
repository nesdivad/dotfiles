#!/usr/bin/env bash
set -euo pipefail

if [ "$(uname)" = "Darwin" ]; then
  rc="$HOME/.zshrc"
else
  rc="$HOME/.bashrc"
fi

path_line='export PATH="$PATH:$HOME/.dotnet/tools"'

if ! rg -qF "$path_line" "$rc" 2>/dev/null; then
  printf '\n# dotnet tools\n%s\n' "$path_line" >> "$rc"
  echo "added dotnet tools to PATH in $rc"
fi

source="https://pkgs.dev.azure.com/azure-public/vside/_packaging/vs-impl/nuget/v3/index.json"
version="5.16.0-1.26627.2"

dotnet tool install -g roslyn-language-server --prerelease --source "$source" --version "$version"
