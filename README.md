# TerminalEmulator

A morphic terminal emulator for [Self](https://selflanguage.org), for working
with Unix shells and full-screen programs such as `vi`, `less`, `man`, `nano`
and `top` from inside a Self world.

## Requirements

- A Self world with ui2.
- `python3` on the `PATH`, for `ptybroker.py`. The broker gives the shell a real
  pty and relays it to Self over a loopback TCP socket.

## Use

Read the module into a world, then tell it where the broker is if this checkout
is not at the default path:

    'path/to/terminalEmulator.self' _RunScript.
    terminalEmulator preferences ptyBroker: 'path/to/ptybroker.py'.

Open a terminal from the desktop background menu ("New Unix Terminal"), or with:

    terminalEmulator terminalMorph launch.

The terminal sits in an ordinary ui2 `windowMorph`: the arrow in its title bar
collapses it to just the title and the X closes it and ends the shell. The two
find each other by role, so `terminalEmulator terminalMorph copy inWindow`
gives a window that can be put anywhere, and the terminal can also be used
without one.

Click in the terminal to give it the keyboard: the cursor is a solid block
while it has it and an outline otherwise. Drag the triangle below the scroll bar,
in the bottom right corner, to resize; the terminal snaps to whole character cells and tells the
shell its new size.

Drag across text to select it, or double-click a word. Copy and paste are on
the middle button menu and the usual keys; paste sends the clipboard to the
shell as if typed. A selection stays on its text as it scrolls, into history
too, and is dropped only when the text under it changes. Alt with a key sends
ESC and then the key.

The mouse wheel, or shift with page up and page down, scrolls back through the
history, as does dragging the scroll bar on the right. While scrolled
back the view stays where it is as output arrives, and typing returns to the
screen.

Preferences, all in `terminalEmulator preferences`:

| slot | default | meaning |
|---|---|---|
| `preferredShellInvocation` | `/usr/bin/env bash -i -` | the command run in the terminal |
| `ptyBroker` | this checkout's `ptybroker.py` | path to the broker |
| `termType` | `xterm` | the `TERM` given to the shell |
| `fontName`, `fontSize` | `courier`, 12 | a fixed-width font for the screen |
| `foreground`, `background` | black, white | the colours of text that sets none |

A session can also be driven without the morph:

    s: terminalEmulator session copyConnectedOnShell: '/bin/sh'.
    s insertString: 'echo hello'. s insertEnter.
    s publicState contents printLine.

The published state also has `rows` and `attrs` (the colour and style of every
cell), `cursorPosition`, `cursorVisible` and `title`, and `topRow`, `viewOffset`
and `historySize` to say where the view is in the history. `scrollViewBy:` and
`scrollViewToBottom` move it.
    s disconnect.

## What it emulates

Enough of xterm and the VT100 for ordinary command line and full-screen
programs:

- cursor movement and addressing, tabs, autowrap, insert mode and origin mode
- erasing, and inserting and deleting lines and characters
- scrolling regions, index and reverse index, scroll up and down
- the alternate screen, with the main screen and cursor restored afterwards
- cursor save and restore, and replies to status and identification queries
- application cursor keys, plus home, end, page up and down, delete and
  control keys
- colour (the 8 and 16 colour sets, 256 colours, and RGB mapped to the nearest
  of the 256), bold, underline and reverse video, with erased areas taking the
  current background
- hiding and showing the cursor, and the window title
- UTF-8 and the DEC line drawing set
- resizing, passed on to the shell, and 1000 lines of history

Not supported: italic, blink and other lesser text attributes, mouse reporting, and
characters outside ASCII. The display shows only ASCII, so
accented letters lose their accents, box drawing becomes `+`, `-` and `|`, and
anything else becomes `?`; each still fills the right number of cells.

The broker listens on a random loopback port without authentication for the
moment between starting and Self connecting to it.

## Tests

    terminalEmulator tests copyRun printLine.

These cover the parser and screen model without a shell or a display.
