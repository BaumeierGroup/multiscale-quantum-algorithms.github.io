#!/bin/zsh

for svg in *.svg; do
  [[ -f "$svg" ]] || continue
  png="${svg:r}.png"

  magick -density 300 "$svg" "$png"
done
