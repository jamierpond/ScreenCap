## screencap: screenshots and screen recordings of any machine

Use `screencap` (`~/.local/bin/screencap`, source `~/projects/ScreenCap`) whenever you need to see a
screen, not `ct screenshot`. It captures one display or one window to a PNG, or records an MP4, on
macOS, Windows and Linux, and prints the file's absolute path on stdout. Read that PNG to look at it.

```bash
screencap                                   # display 1, to a PNG in the system temp folder
screencap --display 2 --out screen.png
screencap --window safari --out safari.png
screencap --record clip.mp4 --seconds 5     # --fps <n> sets the frame rate; the default is 15
screencap --list
```

`--window` matches part of a window's title or its app's name, ignoring case; the largest matching
window wins. `--list` prints one line per display (`display 1  3024x1964`) and one per titled window
(`window  Safari  "Apple"`). `--record` writes H.264 video with no audio; on Linux it needs ffmpeg
on PATH.

### Other machines

On any OS, run it over ssh and copy the file back, then Read it:

```bash
ssh <host> screencap --out x.png && scp <host>:x.png .
```

It captures whatever the logged-in user sees, so someone must be logged in to a desktop; a login
screen does not count. On Linux that desktop must be X11: a Wayland-only session cannot be captured.
`screencap setup` checks what a machine needs before it can capture, fixes what it can, says what a
person must do for the rest, then takes a test capture of display 1. On Linux it installs a virtual
X11 desktop on `DISPLAY=:90` that runs at boot with nobody logged in (it needs nix).

### Exit codes

- 0: the file was written and its path printed.
- 1: the capture failed; the reason is on stderr.
- 2: macOS refused the capture because ScreenCap.app does not have the Screen Recording permission.
  ScreenCap's Permissions window opens on that Mac's screen at the same time. Ask the user to allow
  ScreenCap there; you cannot grant it yourself.
- 64: the arguments were wrong; the usage is printed on stderr.

`screencap --version` prints the version and the commit it was built from, and `screencap docs`
prints this text. Neither captures anything or needs any permission.
