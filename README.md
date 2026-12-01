This is the collection of timew scripts I use in my workspace, with the Mint
MATE desktop. Your mileage may vary.

# timew-change-task.desktop

This is a mate-panel button to pop up a UI menu for switching between recently
active timew tasks.

**Dependencies**: `yad` to display the menu. Other menuing utils would probably
work as well. (Previously I was using `zenity`.)

**Installation**: Drag `timew-change-task.desktop` onto the mate-panel, and it should
make a clickable button with a picture of a clock on it. The icon is just one
that happened to already be present in the OS. Depending on what themes you have
installed, you may need to find another one to use.

The actual selection of items is done by `timew-menu-prompt.bash`. Note that, in
that script, it's hard-coded to search for tags used in the past 3 days. If you
want a longer search period, change it there.

# timew-stop.desktop

This is a mate-panel button to cancel the currently active timew task. Exactly
equivalent to doing `timew stop` in the Terminal.

**Installation**: `timew-stop.desktop` onto the mate-panel. It should make a
clickable button with a picture of a circle-X. If you see no picture, you may
need to change the icon.

# timew-panel-status.bash

This is a script to display the currently tracked task, and time elapsed on it,
in the panel.

**Installation**
1. Do "Add to panel..." -> "Command" to add a Command applet.
2. Configure like so:
    * Command: /path/to/timew-panel-status.bash
    * Interval (seconds): 1
    * Maximum width (chars): 60
    * Show icon: No

# timew-completion.bash

TODO...