#!/bin/sh
set -eu

root=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
stamp=$(date +%Y%m%d-%H%M%S)

backup_file() {
	target=$1
	if [ -f "$target" ] || [ -L "$target" ]; then
		cp -a "$target" "$target.superfinder-backup-$stamp"
	fi
}

install -Dm755 "$root/bin/finder-page" "$HOME/.local/bin/finder-page"
install -Dm755 "$root/bin/black-archive-images" "$HOME/.local/bin/black-archive-images"

mkdir -p "$HOME/.config/yazi"
for file in init.lua keymap.toml yazi.toml theme.toml; do
	backup_file "$HOME/.config/yazi/$file"
	install -Dm644 "$root/config/yazi/$file" "$HOME/.config/yazi/$file"
done

mkdir -p "$HOME/.local/share/finder-pages/.names"
for slot in h j k; do
	if [ ! -f "$HOME/.local/share/finder-pages/.names/$slot" ]; then
		printf 'page-%s\n' "$slot" > "$HOME/.local/share/finder-pages/.names/$slot"
	fi
done

if [ ! -f "$HOME/.local/share/finder-pages/.names/l" ]; then
	printf 'Images\n' > "$HOME/.local/share/finder-pages/.names/l"
fi

printf '%s\n' "Installed Superfinder."
printf '%s\n' "Add config/hypr/superfinder.conf to your Hyprland config, then run: hyprctl reload"
