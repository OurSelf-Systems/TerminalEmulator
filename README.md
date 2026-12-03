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

Preferences, all in `terminalEmulator preferences`:

| slot | default | meaning |
|---|---|---|
| `preferredShellInvocation` | `/usr/bin/env bash -i -` | the command run in the terminal |
| `ptyBroker` | this checkout's `ptybroker.py` | path to the broker |
| `termType` | `xterm` | the `TERM` given to the shell |

A session can also be driven without the morph:

    s: terminalEmulator session copyConnectedOnShell: '/bin/sh'.
    s insertString: 'echo hello'. s insertEnter.
    s publicState contents printLine.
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
- UTF-8 and the DEC line drawing set
- resizing, passed on to the shell, and 1000 lines of history

Not supported: colour and other text attributes (they are parsed and ignored),
mouse reporting, and characters outside ASCII. The display shows only ASCII, so
accented letters lose their accents, box drawing becomes `+`, `-` and `|`, and
anything else becomes `?`; each still fills the right number of cells.

The broker listens on a random loopback port without authentication for the
moment between starting and Self connecting to it.

## Tests

    terminalEmulator tests copyRun printLine.

These cover the parser and screen model without a shell or a display.
