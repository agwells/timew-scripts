#!/usr/bin/env bash

stdout=$(timew get dom.active.tags)
wr=$(echo "$stdout" | grep -ioP 'wr\s*#?\s*\K\d+' | head -n1)

if [[ -n "$wr" ]]; then
    echo "$wr" | xsel -ib
    echo "Copied \"$wr\" to the clipboard"
else
    echo "No WR in current task"
fi
