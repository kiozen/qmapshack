flt() { x=(598 689 770 845 943); ./x.sh tmp.png c:${x[$1]},597 s:1; }
sc() { DISPLAY=:7 xdotool mousemove $1 $2 keydown shift click 1 keyup shift; sleep 1; }
mon() { o=$1; shift; l=; for i in "$@"; do convert $i.png -crop 1318x920+0+60 +repage -resize 60% c_$i.png; l="$l c_$i.png"; done; montage $l -tile 2x -geometry +6+6 $o; }
