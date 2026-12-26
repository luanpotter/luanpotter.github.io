#!/bin/bash

set -euo pipefail

(cd ../../emoji-lens && BASE_PATH=/projects/emoji-lens/ mise run docs:build)

rm -rf emoji-lens
mkdir emoji-lens
cp -r ../../emoji-lens/docs/dist/* ./emoji-lens/
