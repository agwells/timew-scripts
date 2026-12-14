#!/bin/bash

if $(timew >> /dev/null); then
    TASK=$(timew | head -n 1)
    TASK=${TASK#Tracking }    # Remove "Tracking " from the start
    TASK=${TASK#\"}           # Remove the opening quote
    TASK=${TASK%\"}           # Remove the closing quote
    TASK=${TASK//\\\"/\"}     # Turn escaped quotes (\") into plain quotes
    echo "$(timew | head -n 4 | tail -n 1 | awk '{print $2}') $TASK"
else
    # Make it blink into ALL CAPS to try to remind
    # me to set a task.
    MSG=$(timew)
    if expr "$(date +%s | tail -c 2)" % 2 >> /dev/null; then
        echo $MSG
    else
        echo ${MSG^^}
    fi
fi