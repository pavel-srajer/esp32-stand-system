#!/bin/sh
# Vygeneruje STL všech dílů pro všechny kombinace desky a displeje a náhledy PNG.
# Potřebuje OpenSCAD (2021.01 nebo novější); pro PNG bez monitoru xvfb-run.
# Vlastní úhel: TILT=10 ./build.sh
set -e
cd "$(dirname "$0")"
TILT=${TILT:-15}
SCAD=krabicka.scad
RUN=""
command -v xvfb-run >/dev/null 2>&1 && RUN="xvfb-run -a"
rm -rf stl nahled

for disp in GC9A01_128 GC9B72_21; do
  case $disp in
    GC9A01_128) dn=gc9a01-1.28; cam="0,22,26"; dist=170;;
    GC9B72_21)  dn=gc9b72-2.1;  cam="0,25,36"; dist=230;;
  esac
  for board in C3 S3; do
    bn=$(echo $board | tr 'A-Z' 'a-z')
    out=stl/$bn-$dn
    mkdir -p $out
    for part in front disc back rods; do
      openscad -q -o $out/$part.stl -D "part=\"$part\"" -D "board=\"$board\"" -D "display=\"$disp\"" \
        -D "tilt=$TILT" $SCAD
    done
    echo "hotovo: $out"
  done
  # náhledy (S3)
  mkdir -p nahled
  O="--imgsize=1000,900 --colorscheme=Tomorrow -D display=\"$disp\" -D board=\"S3\" -D tilt=$TILT"
  $RUN openscad -q -o nahled/$dn-predek.png --camera=$cam,72,0,25,$dist $O $SCAD
  $RUN openscad -q -o nahled/$dn-zadek.png --camera=$cam,62,0,215,$dist $O $SCAD
  $RUN openscad -q -o nahled/$dn-rez.png --camera=$cam,80,0,90,$dist -D 'part="section"' -D 'section_x=-6.6' $O $SCAD
done
