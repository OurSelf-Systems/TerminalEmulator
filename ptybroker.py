#!/usr/bin/env python3
"""pty broker for terminalEmulator - replaces socat + daemon.

Creates a pty, execs the shell on its slave, self-daemonizes, listens on a
TCP port and forwards bytes between the single TCP client and the pty.

Resize is in-band on the client->pty direction: a 0xFF byte begins a control
message "ROWS COLS\n" which is applied to the pty with TIOCSWINSZ (and so
delivers SIGWINCH to the shell) instead of being written to the shell. 0xFF
never occurs in the terminal's ASCII keystroke stream, so there is no clash.

Usage: ptybroker.py <port> <rows> <cols> <shell-argv...>
"""
import sys, os, pty, fcntl, termios, struct, select, socket, signal


def set_winsize(fd, rows, cols):
    fcntl.ioctl(fd, termios.TIOCSWINSZ, struct.pack('HHHH', rows, cols, 0, 0))


def daemonize():
    if os.fork() > 0:
        os._exit(0)
    os.setsid()
    if os.fork() > 0:
        os._exit(0)
    dn = os.open(os.devnull, os.O_RDWR)
    os.dup2(dn, 0)
    os.dup2(dn, 1)
    os.dup2(dn, 2)
    if dn > 2:
        os.close(dn)


def main():
    if len(sys.argv) < 5:
        sys.exit("usage: ptybroker.py <port> <rows> <cols> <shell-argv...>")
    port = int(sys.argv[1])
    rows = int(sys.argv[2])
    cols = int(sys.argv[3])
    argv = sys.argv[4:]

    # Bind before daemonizing so the port is listening the moment the
    # launching process returns (no connect race for the Self side).
    srv = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
    srv.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
    srv.bind(('127.0.0.1', port))
    srv.listen(1)

    daemonize()

    pid, master_fd = pty.fork()
    if pid == 0:
        # child: the pty slave is fds 0/1/2; set the size then become the shell.
        # TERM=ansi matches what this emulator implements (cursor addressing,
        # erase, no colour/alt-screen/scroll-region) so TUIs like top use only
        # sequences we handle instead of the inherited terminal's richer set.
        os.environ['TERM'] = 'ansi'
        try:
            set_winsize(0, rows, cols)
        except Exception:
            pass
        os.execvp(argv[0], argv)
        os._exit(127)

    srv.settimeout(30)
    try:
        conn, _ = srv.accept()
    except Exception:
        try:
            os.kill(pid, signal.SIGTERM)
        except Exception:
            pass
        return
    srv.close()

    MARK = 0xFF
    in_ctl = False
    ctl = bytearray()
    try:
        while True:
            try:
                r, _, _ = select.select([conn, master_fd], [], [])
            except (OSError, ValueError):
                break
            if conn in r:
                try:
                    data = conn.recv(65536)
                except OSError:
                    break
                if not data:
                    break
                out = bytearray()
                for b in data:
                    if in_ctl:
                        if b == 0x0A:
                            try:
                                p = ctl.split()
                                set_winsize(master_fd, int(p[0]), int(p[1]))
                            except Exception:
                                pass
                            in_ctl = False
                            ctl = bytearray()
                        else:
                            ctl.append(b)
                    elif b == MARK:
                        in_ctl = True
                        ctl = bytearray()
                    else:
                        out.append(b)
                if out:
                    try:
                        os.write(master_fd, bytes(out))
                    except OSError:
                        break
            if master_fd in r:
                try:
                    data = os.read(master_fd, 65536)
                except OSError:
                    data = b''
                if not data:
                    break
                try:
                    conn.sendall(data)
                except OSError:
                    break
    finally:
        for fn in (lambda: conn.close(),
                   lambda: os.close(master_fd),
                   lambda: os.kill(pid, signal.SIGTERM)):
            try:
                fn()
            except Exception:
                pass


if __name__ == '__main__':
    main()
