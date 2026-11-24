#!/usr/bin/env bash
set -e
SRC="$HOME/silksong-cursor-src"
THEME="SilksongCursor"
OUT="$HOME/.local/share/icons/$THEME"

mkdir -p "$SRC" "$OUT/cursors"
unzip -oq "$HOME/Downloads/silksongcurtheme.zip" -d "$SRC"
win2xcur "$SRC"/*.cur "$SRC"/*.ani -o "$OUT/cursors/"

cat >"$OUT/index.theme" <<EOF
[Icon Theme]
Name=$THEME
Comment=Silksong cursor (converted from Windows)
Inherits=Adwaita
EOF

cd "$OUT/cursors"
link() {
  src="$1"
  shift
  for n in "$@"; do ln -sf "$src" "$n"; done
}

link normalselectss default left_ptr arrow top_left_arrow
link helpselectss help question_arrow whats_this left_ptr_help
link workinginbackgroundss progress left_ptr_watch 08e8e1c95fe2fc01f976f1e063a24ccd 3ecb610c1bf2410f44200f48c40d3599
link busyssani wait watch
link textselect text xterm ibeam
link penss pencil
link unavaliabless not-allowed crossed_circle forbidden no-drop dnd-no-drop circle
link verticalss ns-resize v_double_arrow sb_v_double_arrow size_ver row-resize n-resize s-resize top_side bottom_side
link horizontalss ew-resize h_double_arrow sb_h_double_arrow size_hor col-resize e-resize w-resize left_side right_side
link diagonal1 nwse-resize size_fdiag nw-resize se-resize top_left_corner bottom_right_corner
link diagonal2 nesw-resize size_bdiag ne-resize sw-resize top_right_corner bottom_left_corner
link movess move fleur all-scroll size_all grabbing closed_hand
link alternateselectss up_arrow center_ptr
link linkselectss pointer hand1 hand2 pointing_hand link
link locationselectss crosshair cross tcross
link personselectss grab openhand

echo "Done: $OUT"
