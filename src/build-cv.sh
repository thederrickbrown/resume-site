#!/bin/zsh
# Renders src/cv.html to DerrickBrown.pdf (the "Download CV" file) and src/cv-trades.html to DerrickBrown-hvac.pdf with headless Chrome.
cd "${0:A:h}/.."
for src out in cv.html DerrickBrown.pdf cv-trades.html DerrickBrown-hvac.pdf; do
  "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" --headless=new --disable-gpu --no-pdf-header-footer \
    --print-to-pdf="$PWD/$out" "file://$PWD/src/$src" 2>/dev/null
done
ls -l DerrickBrown.pdf DerrickBrown-hvac.pdf
