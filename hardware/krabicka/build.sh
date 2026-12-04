#!/bin/sh
# Vygeneruje STL všech dílů pro všechny kombinace desky a displeje a náhledy PNG.
# Potřebuje OpenSCAD (2021.01 nebo novější); pro PNG bez monitoru xvfb-run.
# Vlastní úhel: TILT=30 ./build.sh
set -e
cd "$(dirname "$0")"
TILT=${TILT:-25}
SCAD=krabicka.scad
RUN=""
command -v xvfb-run >/dev/null 2>&1 && RUN="xvfb-run -a"

for disp in GC9A01_128 GC9B72_21; do
  case $disp in GC9A01_128) dn=gc9a01-1.28;; GC9B72_21) dn=gc9b72-2.1;; esac
  for board in C3 S3; do
    bn=$(echo $board | tr 'A-Z' 'a-z')
    out=stl/$bn-$dn
    mkdir -p $out
    for part in shell bezel clamp base rods; do
      openscad -q -o $out/$part.stl -D "part=\"$part\"" -D "board=\"$board\"" -D "display=\"$disp\"" \
        -D "tilt=$TILT" $SCAD
    done
    echo "hotovo: $out"
  done
  # náhledy (S3)
  mkdir -p nahled
  $RUN openscad -q -o nahled/$dn-predek.png --imgsize=1000,800 --camera=0,30,30,70,0,35,0 --viewall --autocenter \
    --colorscheme=Tomorrow -D "display=\"$disp\"" -D 'board="S3"' -D "tilt=$TILT" $SCAD
  $RUN openscad -q -o nahled/$dn-zadek.png --imgsize=1000,800 --camera=0,30,30,60,0,215,0 --viewall --autocenter \
    --colorscheme=Tomorrow -D "display=\"$disp\"" -D 'board="S3"' -D "tilt=$TILT" $SCAD
  $RUN openscad -q -o nahled/$dn-rez.png --imgsize=1000,800 --camera=0,38,38,75,0,90,230 \
    --colorscheme=Tomorrow -D 'part="section"' -D 'section_x=-6.6' -D "display=\"$disp\"" -D 'board="S3"' \
    -D "tilt=$TILT" $SCAD
done
