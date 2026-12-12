#!/bin/bash
# open1.sh <png>: from a fresh layout, open track A's details on the points tab
cd ${T:?}
./x.sh $1 c:9,686 s:1 c:9,379 s:1 c:9,71 s:1 c:9,71 s:1 c:1353,128 s:1 r:1450,157 s:1 c:1432,169 s:2
kill -0 $(cat app.pid) 2>/dev/null && echo "app alive" || { echo "APP GONE"; exit; }
./x.sh $1 c:863,567 g:536,765,60,765 s:1
