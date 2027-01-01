#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
head -n 1 reproduction/sources.sha256 | shasum -a 256 -c -
mkdir -p data/derived/sage_v1 reproduction/results
unzip -oq upstream/sage_v1/sj-zip-2-jcr-10.1177_00220027251383563.zip -d data/derived/sage_v1
shasum -a 256 -c reproduction/sources.sha256
Rscript --vanilla reproduction/annual.R
Rscript --vanilla reproduction/halfyear.R
