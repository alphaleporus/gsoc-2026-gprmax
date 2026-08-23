#!/bin/bash
# Run from ~/Downloads/pages. Adjust SRC if needed.
set -e
SRC=~/Downloads/pages/assets

cp "$SRC/Marimo Logotype Wide.svg"      assets/marimo-logo.svg
cp "$SRC/Gprmax Image.jpeg"             assets/hero.jpg
cp "$SRC/Cylinder Bscan Results.webp"   assets/plot-bscan-existing.webp

echo; ls -lh assets/*.svg assets/hero.jpg assets/plot-bscan-existing.webp
