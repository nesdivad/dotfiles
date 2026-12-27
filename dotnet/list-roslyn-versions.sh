#!/usr/bin/env bash
# List available roslyn-language-server versions with publish date, newest last.
set -euo pipefail

source="https://pkgs.dev.azure.com/azure-public/vside/_packaging/vs-impl/nuget/v3/index.json"

registrations=$(curl -fsS "$source" | jq -r '.resources[] | select(."@type" == "RegistrationsBaseUrl/3.6.0") | ."@id"')
index=$(curl -fsS "${registrations}roslyn-language-server/index.json")

# Pages are usually inlined in the index; fetch the ones that are not.
pages=$(
  echo "$index" | jq -c '.items[] | select(.items != null)'
  echo "$index" | jq -r '.items[] | select(.items == null) | ."@id"' | while read -r page; do
    curl -fsS "$page"
  done
)

echo "$pages" |
  jq -r '.items[].catalogEntry | "\(.published[:10])  \(.version)"' |
  sort -k2,2V
