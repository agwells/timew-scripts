This is the collection of timew scripts I use in my workspace, with the Mint
MATE desktop. Your mileage may vary.

# Setup

The `.desktop` files and the panel Command applet run the scripts by name, not by
full path. So first, put the scripts on your `PATH` by symlinking them into
`~/.local/bin`. From the folder this README is in:

```sh
ln -s "$PWD/timew-menu-prompt.bash" ~/.local/bin/timew-menu-prompt.bash
ln -s "$PWD/timew-panel-status.bash" ~/.local/bin/timew-panel-status.bash
ln -s "$PWD/extensions/copy.sh" ~/.local/bin/timew-copy.sh
```

`~/.local/bin` must be on the `PATH` of your desktop session, not just your
terminal. To check, run this and look for `~/.local/bin` in the output:

```sh
tr '\0' '\n' < /proc/$(pgrep -u "$USER" -x mate-panel)/environ | grep ^PATH=
```

If you have only just made `~/.local/bin`, you may need to log out and back in
before it shows up.

# timew-change-task.desktop

This is a mate-panel button to pop up a UI menu for switching between recently
active timew tasks.

**Dependencies**: `yad` to display the menu. Other menuing utils would probably
work as well. (Previously I was using `zenity`.)

**Installation**: Do the [Setup](#setup) steps, then drag
`timew-change-task.desktop` onto the mate-panel. It should make a clickable
button with the `document-open-recent` icon from your icon theme. If you see no
picture, you may need to change the icon.

The actual selection of items is done by `timew-menu-prompt.bash`. Note that, in
that script, it's hard-coded to search for tags used in the past 3 days. If you
want a longer search period, change it there.

# timew-stop.desktop

This is a mate-panel button to cancel the currently active timew task. Exactly
equivalent to doing `timew stop` in the Terminal.

**Installation**: Drag `timew-stop.desktop` onto the mate-panel. It should make
a clickable button with the `dialog-close` icon from your icon theme. If you see
no picture, you may need to change the icon.

# timew-copy.desktop

This is a mate-panel button to copy the WR number from the current timew task's
tags to the clipboard. For example, if the task is `WR494980 quoting`, it copies
`494980`. The work is done by `extensions/copy.sh`.

**Dependencies**: `xsel` to write to the clipboard.

**Installation**: Do the [Setup](#setup) steps, then drag `timew-copy.desktop`
onto the mate-panel. It should make a clickable button with the `edit-copy` icon
from your icon theme.

# timew-panel-status.bash

This is a script to display the currently tracked task, and time elapsed on it,
in the panel.

**Installation**
1. Do the [Setup](#setup) steps.
2. Do "Add to panel..." -> "Command" to add a Command applet.
3. Configure like so:
    * Command: timew-panel-status.bash
    * Interval (seconds): 1
    * Maximum width (chars): 60
    * Show icon: No

# timew-completion.bash

TODO...