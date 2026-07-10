#!/bin/bash
for pid in $(ps -e -o pid=); do 
    chrt -o -p 0 "$pid" 2>/dev/null
    renice -n 0 -p "$pid" 2>/dev/null
done
