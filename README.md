# Superfinder

Black Archive finder pages for Hyprland + Yazi, with a dedicated image wall.

Superfinder adds four indexed finder pages mapped to `h`, `j`, `k`, and `l`.
The `l` page is treated as the image index and opens in the Black Archive Images
viewer.

## Features

- `Space+h/j/k/l` in Yazi indexes the hovered file or directory into a page.
- `SUPER+Q`, then `h/j/k/l` opens an indexed page.
- Page names are stored in `~/.local/share/finder-pages/.names`.
- The image page opens as a themed thumbnail wall.
- Image viewer supports drag-and-drop, import from clipboard, latest-download
  import, removal from index, rename, and a toggleable preview panel.

## Dependencies

Arch packages:

```sh
sudo pacman -S --needed yazi kitty python-pyqt6 python-pillow wl-clipboard \
  fd ripgrep fzf zoxide ffmpeg poppler imagemagick 7zip jq resvg ueberzugpp \
  grim slurp
```

Optional but useful:

```sh
sudo pacman -S --needed rofi dolphin mpv gwenview
```

## Install

```sh
./install.sh
```

The installer copies scripts to `~/.local/bin` and Yazi config files to
`~/.config/yazi`. Existing Yazi files are backed up first.

Add the Hyprland snippet from `config/hypr/superfinder.conf` to your
`hyprland.conf`, then reload Hyprland:

```sh
hyprctl reload
```

## Keys

Yazi:

- `Space+h/j/k/l`: index hovered item into a page
- `Space+Shift+h/j/k/l`: name a page
- `Space+d`: remove hovered item from current finder page
- `Space+c`: import copied Firefox image/link into the image page
- `Space+Shift+d`: index latest image from `~/Downloads`
- `i`: open current page as image wall
- `n`: open nvim in the current Yazi page

Hyprland:

- `SUPER+Q`, then `h/j/k`: open page in Yazi
- `SUPER+Q`, then `l`: open Images page in the image wall
- `SUPER+Q`, then `Shift+L`: open Images page in big mode
- `SUPER+Q`, then `c`: import copied Firefox image/link
- `SUPER+Q`, then `d`: index latest image from Downloads
- `SUPER+Q`, then `n`, then `h/j/k/l`: name a page
- `SUPER+SHIFT+P`: take a region screenshot and index it into Images

Black Archive Images:

- `h` / left: previous image
- `l` / right: next image
- `v`: toggle preview panel
- `f`: fullscreen
- `n`: rename selected image
- `d`: remove selected image from index
- `c` or `Ctrl+V`: import copied Firefox image/link
- `Ctrl+D`: index latest image from Downloads
- `o` / Enter: open selected image externally
- `r`: reload
- Escape: close

Drag a thumbnail to export the original file URL to other apps.
