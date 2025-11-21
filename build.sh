#!/bin/bash

set -xeuo pipefail

V=$(curl -s -L -H "Accept: application/vnd.github+json" https://api.github.com/repos/QwenLM/qwen-code/releases | jq -r '.[] | select(.tag_name | test("^v\\d+\\.\\d+\\.\\d+$")) | .tag_name' | head -n 1)

docker build --build-arg QWEN_VERSION="$V" . -t "qwen-code:latest" -t "qwen-code:$V"

echo "build qwen-code:$V"
