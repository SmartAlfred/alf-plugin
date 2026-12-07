#!/bin/sh
# Builds the ZIP for OpenAI's plugin directory (ChatGPT and Codex) from this folder.
# Upload it at https://platform.openai.com/plugins. Usage: sh openai/build.sh
set -eu
cd "$(dirname "$0")"
version=$(python3 -c 'import json; print(json.load(open("plugin.json"))["version"])')
mkdir -p ../dist
out="../dist/alf-openai-$version.zip"
rm -f "$out"
zip -q -X -r "$out" plugin.json mcp.json skills assets
echo "$out"
