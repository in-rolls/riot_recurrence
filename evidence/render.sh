#!/bin/sh
set -eu
shasum -a 256 -c "$(dirname "$0")/sources.sha256"
pdftoppm -f 17 -singlefile -r 144 -x 100 -y 374 -W 986 -H 572 -png riot.pdf annual
pdftoppm -f 19 -singlefile -r 144 -x 82 -y 410 -W 1064 -H 214 -png riot.pdf precision
pdftoppm -f 3 -singlefile -r 144 -x 140 -y 472 -W 958 -H 256 -png supp.pdf half_year
pdftoppm -f 19 -singlefile -r 144 -x 82 -y 632 -W 1044 -H 262 -png riot.pdf inference
