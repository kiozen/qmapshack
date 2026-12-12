#!/bin/bash
cd ${T:?}
kill $(cat app.pid); for i in $(seq 20); do kill -0 $(cat app.pid) 2>/dev/null || break; sleep .5; done
kill $(cat xephyr.pid); sleep 1; ps -o pid,args -p $(cat xephyr.pid),$(cat app.pid)
