#!/bin/bash

set -euo pipefail

(cd ../../comparrot && BASE_PATH=/projects/comparrot/ mise run docs:build)

rm -rf comparrot
mkdir comparrot
cp -r ../../comparrot/docs/dist/* ./comparrot/
