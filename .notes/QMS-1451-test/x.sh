#!/bin/bash
# x.sh <png> <cmd>... ; cmd: c:x,y left  r:x,y right  d:x,y double  m:x,y move  k:key  s:sec  g:x1,y1,x2,y2 drag
export DISPLAY=:7; o=$1; shift
for a in "$@"; do v=${a#*:}; IFS=, read x y x2 y2 <<<"$v"
case $a in c:*) xdotool mousemove $x $y click 1;; r:*) xdotool mousemove $x $y click 3;; d:*) xdotool mousemove $x $y click --repeat 2 --delay 80 1;; m:*) xdotool mousemove $x $y;; k:*) xdotool key $v;; s:*) sleep $v;;
g:*) xdotool mousemove $x $y mousedown 1; sleep .2; xdotool mousemove $(((x+x2)/2)) $(((y+y2)/2)); sleep .2; xdotool mousemove $x2 $y2; sleep .2; xdotool mouseup 1;; esac; sleep .6; done
import -window root $o
