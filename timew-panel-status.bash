#!/bin/bash

if $(timew >> /dev/null); then
    # Remove the quotes timew puts around tags, then turn the escaped
    # quotes inside a tag (\") back into plain quotes
    TASK=$(timew | head -n 1 | sed -E 's/(^| )"/\1/g; s/([^\\])"( |$)/\1\2/g; s/\\"/"/g')
    echo "$(timew | head -n 4 | tail -n 1 | awk '{print $2}') ${TASK#Tracking }"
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