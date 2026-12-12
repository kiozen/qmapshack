#!/bin/bash
# up.sh <gpx>...: start Xephyr and the app, prints PIDs
cd ${T:?}
Xephyr :7 -screen 1600x1000+150+90 >xephyr.log 2>&1 & echo $! > xephyr.pid
sleep 2
./start.sh "$@" >app.log 2>&1 & echo $! > app.pid
sleep 8
for w in $(DISPLAY=:7 xdotool search --name QMapShack); do g=$(DISPLAY=:7 xdotool getwindowgeometry $w | grep -c 800x649); [ $g = 1 ] && DISPLAY=:7 xdotool windowsize $w 1600 1000; done
sleep 1
ps -o pid,args -p $(cat xephyr.pid),$(cat app.pid)
