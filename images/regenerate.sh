#!/usr/bin/env bash
# Regenerates images/ from the design files.
#   ./images/regenerate.sh          # everything
#   ./images/regenerate.sh pcb      # board renders + layer SVGs only
#   ./images/regenerate.sh sch      # schematic PDF only
set -euo pipefail

cd "$(dirname "$0")/.."

KICAD_CLI="${KICAD_CLI:-C:/Program Files/KiCad/10.0/bin/kicad-cli.exe}"
PCB=KiCad/Rev1/Main_PDB.kicad_pcb
SCH=KiCad/Rev1/Main_PDB.kicad_sch
OUT=images

do_pcb=0
do_sch=0
if [ "$#" -eq 0 ]; then
  do_pcb=1; do_sch=1
else
  for target in "$@"; do
    case "$target" in
      pcb) do_pcb=1 ;;
      sch) do_sch=1 ;;
      all) do_pcb=1; do_sch=1 ;;
      *) echo "usage: $0 [pcb|sch|all]..." >&2; exit 2 ;;
    esac
  done
fi

mkdir -p "$OUT"

if [ "$do_pcb" = 1 ]; then
  "$KICAD_CLI" pcb render -o "$OUT/board-iso.png" --quality high --perspective \
    --rotate '-30,0,-35' --zoom 0.7 --width 2000 --height 1500 \
    --background transparent "$PCB"

  "$KICAD_CLI" pcb render -o "$OUT/board-top.png" --side top --quality high \
    --width 2000 --height 1500 --background transparent "$PCB"

  # Every copper layer carries silkscreen so parts can be located on it; the
  # inner layers use the top silk, B.Cu uses the bottom silk plus the top silk.
  for pair in "F.Cu,F.SilkS:layer-f-cu" "In1.Cu,F.SilkS:layer-in1-cu" \
              "In2.Cu,F.SilkS:layer-in2-cu" "In3.Cu,F.SilkS:layer-in3-cu" \
              "In4.Cu,F.SilkS:layer-in4-cu" "B.Cu,B.SilkS,F.SilkS:layer-b-cu"; do
    L="${pair%%:*}"; N="${pair##*:}"
    "$KICAD_CLI" pcb export svg -o "$OUT/$N.svg" --mode-single \
      --layers "$L,Edge.Cuts" --exclude-drawing-sheet --page-size-mode 2 \
      --check-zones "$PCB"
  done

  sed -i -e 's/#D0D2CD/#555555/g' -e 's/#F2EDA1/#000000/g' "$OUT"/layer-*.svg

  echo "Regenerated $OUT/ board renders and layer SVGs"
fi

if [ "$do_sch" = 1 ]; then
  "$KICAD_CLI" sch export pdf -o "$OUT/schematic.pdf" "$SCH"

  echo "Regenerated $OUT/schematic.pdf"
fi
